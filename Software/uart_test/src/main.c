/*
 * Solar E-Ink v2 (rev I) bring-up test.
 *
 * On the console UART (UART20, TX P1.04, RX P1.05, 115200 8N1, through the CP2102N) it reports:
 *   - the two crystals: Y1 32 MHz starts, Y2 32.768 kHz starts, and Y2 measured against Y1
 *   - the I2C devices: SHT41 (0x44), RV-3032-C7 (0x51), RT6160A (0x75). Read-only, nothing is written
 *     to the RTC or the regulator.
 *   - the FRAM (MB85RS256B on the display SPI bus): ID, boot counter, address lines, every byte
 *     written and read back. Contents are restored; only a boot counter at 0x1FF0 is kept.
 * Then it prints a line every second with the three buttons and echoes received characters.
 * Typing 'c' runs an 80 s clock calibration against the RTC.
 * Typing 'd' or pressing BTN0 draws a test picture on the e-paper display (Waveshare 4.2" V2, SSD1683).
 *   - the battery voltage (ADC on P1.06 through the switched divider) and the charger status lines
 * Typing 'p' arms the power-down / wake test: unplug USB and the board then behaves like the product:
 * it wakes (wake timer every minute, or a button), shows a wake count and the battery voltage on the
 * display, logs the wake in the FRAM and powers itself down. Plug USB back in to get the report.
 * Typing 's' arms the solar check: the same battery cycle, but every wake also logs and shows how much
 * of the time the harvester reports "charging" (the panel is only connected while USB is unplugged).
 * Typing 't' arms the battery-voltage trend run: on battery the board wakes once a minute, stores the
 * battery voltage in the FRAM and powers down at once (display refreshed only every 10th wake), so the
 * run itself draws almost nothing. This is how to see whether the solar panel charges the battery.
 * Typing 'x' tests the radio: it listens for Bluetooth LE advertisers (receive), counts the ones that
 * answer its scan requests (transmit), then advertises as "Solar E-Ink" for a minute.
 * Typing 'a' tests the RTC alarm: first that the alarm reaches the processor, then it arms the same
 * battery cycle with the RTC alarm as the wake source (it rewrites the RTC's seconds to do so).
 * It does not pulse TPL_DONE, so on battery the wake timer keeps the 3.3 V rail on.
 */
#include <zephyr/kernel.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/hci.h>
#include <zephyr/device.h>
#include <zephyr/drivers/clock_control.h>
#include <zephyr/drivers/clock_control/nrf_clock_control.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/hwinfo.h>
#include <zephyr/drivers/adc.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/drivers/spi.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/sys/onoff.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/reboot.h>
#include <string.h>
#include <hal/nrf_clock.h>
#include <hal/nrf_timer.h>
#include <nrfx.h>

#define SHT41_ADDR   0x44
#define RV3032_ADDR  0x51
#define RT6160_ADDR  0x75

static const struct device *const console = DEVICE_DT_GET(DT_CHOSEN(zephyr_console));
static const struct device *const i2c = DEVICE_DT_GET(DT_NODELABEL(i2c21));
static const struct device *const spi = DEVICE_DT_GET(DT_NODELABEL(spi00));

#define BOARD_PINS DT_PATH(zephyr_user)
static const struct gpio_dt_spec epd_cs = GPIO_DT_SPEC_GET(BOARD_PINS, epd_cs_gpios);
static const struct gpio_dt_spec epd_dc = GPIO_DT_SPEC_GET(BOARD_PINS, epd_dc_gpios);
static const struct gpio_dt_spec epd_reset = GPIO_DT_SPEC_GET(BOARD_PINS, epd_reset_gpios);
static const struct gpio_dt_spec epd_busy = GPIO_DT_SPEC_GET(BOARD_PINS, epd_busy_gpios);
static const struct gpio_dt_spec fram_cs = GPIO_DT_SPEC_GET(BOARD_PINS, fram_cs_gpios);
static const struct gpio_dt_spec bat_meas_en = GPIO_DT_SPEC_GET(BOARD_PINS, bat_meas_en_gpios);
static const struct gpio_dt_spec tpl_done = GPIO_DT_SPEC_GET(BOARD_PINS, tpl_done_gpios);
static const struct gpio_dt_spec usb_det = GPIO_DT_SPEC_GET(BOARD_PINS, usb_det_gpios);
static const struct gpio_dt_spec batt_conn = GPIO_DT_SPEC_GET(BOARD_PINS, batt_conn_gpios);
static const struct gpio_dt_spec chg = GPIO_DT_SPEC_GET(BOARD_PINS, chg_gpios);
static const struct gpio_dt_spec rtc_int = GPIO_DT_SPEC_GET(BOARD_PINS, rtc_int_gpios);
static const struct adc_dt_spec vbat_adc = ADC_DT_SPEC_GET(BOARD_PINS);

/* 4 MHz, mode 0: well inside the FRAM's and the SSD1683's limits */
static const struct spi_config spi_cfg = {
	.frequency = 4000000U,
	.operation = SPI_OP_MODE_MASTER | SPI_TRANSFER_MSB | SPI_WORD_SET(8),
};

static const struct gpio_dt_spec buttons[] = {
	GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios),
	GPIO_DT_SPEC_GET(DT_ALIAS(sw1), gpios),
	GPIO_DT_SPEC_GET(DT_ALIAS(sw2), gpios),
};

static bool lf_ok;      /* kernel sleeps need the 32 kHz clock: busy-wait until it is known to run */
static int failures;

static void delay_ms(uint32_t ms)
{
	if (lf_ok) {
		k_msleep(ms);
	} else {
		k_busy_wait(ms * 1000U);
	}
}

static void result(const char *what, bool ok)
{
	printk("  [%s] %s\n", ok ? "PASS" : "FAIL", what);
	failures += ok ? 0 : 1;
}

/* ---------------------------------------------------------------- crystals */

static bool hfxo_start(void)
{
	static struct onoff_client cli;
	nrf_clock_hfclk_t src;
	int res;

	sys_notify_init_spinwait(&cli.notify);
	if (onoff_request(z_nrf_clock_control_get_onoff(CLOCK_CONTROL_NRF_SUBSYS_HF), &cli) < 0) {
		return false;
	}
	for (int i = 0; i < 1000 && sys_notify_fetch_result(&cli.notify, &res) != 0; i++) {
		k_busy_wait(1000);
	}
	return sys_notify_fetch_result(&cli.notify, &res) == 0 && res >= 0 &&
	       nrf_clock_is_running(NRF_CLOCK, NRF_CLOCK_DOMAIN_HFCLK, &src) &&
	       src == NRF_CLOCK_HFCLK_HIGH_ACCURACY;
}

static bool lfxo_wait(uint32_t *ms, bool *running)
{
	nrf_clock_lfclk_t src = NRF_CLOCK_LFCLK_RC;

	*running = false;
	for (*ms = 0; *ms < 5000; *ms += 10) {
		*running = nrf_clock_is_running(NRF_CLOCK, NRF_CLOCK_DOMAIN_LFCLK, &src);
		if (*running && src == NRF_CLOCK_LFCLK_XTAL) {
			return true;
		}
		k_busy_wait(10000);
	}
	return false;
}

/* TIMER20 free-running at 16 MHz from the 32 MHz crystal (which hfxo_start() keeps on, also in sleep) */
static void hf_timer_start(void)
{
	nrf_timer_mode_set(NRF_TIMER20, NRF_TIMER_MODE_TIMER);
	nrf_timer_bit_width_set(NRF_TIMER20, NRF_TIMER_BIT_WIDTH_32);
	nrf_timer_prescaler_set(NRF_TIMER20, 0);
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_CLEAR);
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_START);
}

static uint32_t hf_now(void)
{
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_CAPTURE0);
	return nrf_timer_cc_get(NRF_TIMER20, NRF_TIMER_CC_CHANNEL0);
}

/*
 * While the CPU sleeps the system timer keeps time with the 32 kHz clock; awake it counts 1 MHz from
 * the 32 MHz crystal. So the system time that passes across a sleep, compared with TIMER20, gives the
 * difference between the two clocks. Returns (Y1 error - 32 kHz error) in parts per million.
 */
static int32_t hf_minus_lf_ppm(uint32_t sleep_ms)
{
	k_msleep(20);                                   /* start right after a wake-up, like the end point */
	uint32_t hf0 = hf_now();
	uint64_t sys0 = k_cycle_get_64();

	k_msleep(sleep_ms);
	uint32_t hf1 = hf_now();
	uint64_t sys1 = k_cycle_get_64();

	int64_t hf_us16 = (int64_t)(uint32_t)(hf1 - hf0);       /* 1/16 us */
	int64_t sys_us16 = (int64_t)(sys1 - sys0) * 16;
	return (int32_t)(((hf_us16 - sys_us16) * 1000000) / sys_us16);
}

/* TIMER20 value at the moment the RTC's seconds register changes (polled over I2C, about 0.4 ms steps) */
static int rtc_edge(uint32_t *t)
{
	uint8_t s0, s;

	if (i2c_reg_read_byte(i2c, 0x51, 0x01, &s0)) {
		return -EIO;
	}
	do {
		if (i2c_reg_read_byte(i2c, 0x51, 0x01, &s)) {
			return -EIO;
		}
		*t = hf_now();
	} while (s == s0);
	return 0;
}

/* Y1 against the RV-3032 (temperature-compensated, 2.5 ppm grade). Positive = Y1 fast. */
static int hf_vs_rtc_ppm(uint32_t seconds, int32_t *ppm)
{
	uint32_t t0, t1;

	if (rtc_edge(&t0)) {
		return -EIO;
	}
	k_msleep(seconds * 1000 - 500);
	if (rtc_edge(&t1)) {
		return -EIO;
	}
	int64_t el = (int64_t)(uint32_t)(t1 - t0);              /* 1/16 us */
	int64_t n = (el + 8000000) / 16000000;                  /* whole seconds on the RTC */

	*ppm = (int32_t)((el - n * 16000000) / (n * 16));
	return 0;
}

/* INTCAP code for a wanted capacitance per pin, as in the SDK's soc.c (nRF54L15 product specification) */
static uint32_t lfxo_intcap(uint32_t femtofarad)
{
	uint32_t trim = NRF_FICR->XOSC32KTRIM;
	uint32_t offset = (trim & FICR_XOSC32KTRIM_OFFSET_Msk) >> FICR_XOSC32KTRIM_OFFSET_Pos;
	uint32_t field = (trim & FICR_XOSC32KTRIM_SLOPE_Msk) >> FICR_XOSC32KTRIM_SLOPE_Pos;
	uint32_t mask = FICR_XOSC32KTRIM_SLOPE_Msk >> FICR_XOSC32KTRIM_SLOPE_Pos;
	uint32_t sign = mask - (mask >> 1);
	int32_t slope = (int32_t)(field ^ sign) - (int32_t)sign;
	uint32_t enc = ((femtofarad - 4000UL) * 2UL) / 1000UL;
	uint32_t mid = (enc - 4UL) * (uint32_t)(slope + 392) + (offset << 3UL);

	return (mid >> 9UL) + (((mid & BIT_MASK(9)) > (BIT_MASK(9) / 2)) ? 1 : 0);
}

static bool clocks_ok;      /* both crystals run and TIMER20 is counting */

static void test_crystals(void)
{
	uint32_t ms;
	bool running;

	printk("Crystals\n");
	bool hf = hfxo_start();

	result("Y1 32 MHz crystal starts", hf);
	bool xtal = lfxo_wait(&ms, &running);

	lf_ok = running;
	result("Y2 32.768 kHz crystal starts", xtal);
	if (!hf || !xtal) {
		return;
	}
	hf_timer_start();
	clocks_ok = true;

	int32_t d = -hf_minus_lf_ppm(4000);

	printk("         Y2 runs %d ppm against Y1 (4 s); type 'c' for the calibration against the RTC\n", d);
	result("Y2 within 100 ppm of Y1", d > -100 && d < 100);
}

/* Console command 'c': absolute errors of both crystals and Y2's response to its load capacitors (80 s) */
static void clock_study(void)
{
	static const uint32_t caps_ff[] = { 6000, 9000, 12000, 15500, 18000 };
	int32_t hf_ppm;

	if (!clocks_ok || !device_is_ready(i2c)) {
		printk("calibration needs both crystals and the RTC\n");
		return;
	}
	printk("Clock calibration against the RV-3032 (takes about 80 s)\n");
	if (hf_vs_rtc_ppm(60, &hf_ppm)) {
		printk("  RTC not readable\n");
		return;
	}
	printk("  Y1 32 MHz:     %d ppm (60 s against the RTC, resolution about 7 ppm)\n", hf_ppm);
	printk("  Y2 32.768 kHz: %d ppm with the current setting (code %u)\n",
	       hf_ppm - hf_minus_lf_ppm(4000), (unsigned int)NRF_OSCILLATORS->XOSC32KI.INTCAP);

	uint32_t saved = NRF_OSCILLATORS->XOSC32KI.INTCAP;

	for (size_t i = 0; i < ARRAY_SIZE(caps_ff); i++) {
		uint32_t code = lfxo_intcap(caps_ff[i]);

		NRF_OSCILLATORS->XOSC32KI.INTCAP = code;
		k_msleep(300);
		printk("  Y2 with %u.%u pF per pin (code %u): %d ppm\n", caps_ff[i] / 1000,
		       (caps_ff[i] % 1000) / 100, (unsigned int)code, hf_ppm - hf_minus_lf_ppm(2000));
	}
	NRF_OSCILLATORS->XOSC32KI.INTCAP = saved;
	printk("done\n");
}

/* ---------------------------------------------------------------- I2C */

static uint8_t crc8(const uint8_t *d, size_t n)          /* Sensirion: poly 0x31, init 0xFF */
{
	uint8_t crc = 0xFF;

	for (size_t i = 0; i < n; i++) {
		crc ^= d[i];
		for (int b = 0; b < 8; b++) {
			crc = (crc & 0x80) ? (uint8_t)((crc << 1) ^ 0x31) : (uint8_t)(crc << 1);
		}
	}
	return crc;
}

static int sht41_cmd(uint8_t cmd, uint32_t wait_ms, uint16_t *a, uint16_t *b)
{
	uint8_t rx[6];
	int err = i2c_write(i2c, &cmd, 1, SHT41_ADDR);

	if (err) {
		return err;
	}
	delay_ms(wait_ms);
	err = i2c_read(i2c, rx, sizeof(rx), SHT41_ADDR);
	if (err) {
		return err;
	}
	if (crc8(&rx[0], 2) != rx[2] || crc8(&rx[3], 2) != rx[5]) {
		return -EBADMSG;
	}
	*a = (uint16_t)(rx[0] << 8 | rx[1]);
	*b = (uint16_t)(rx[3] << 8 | rx[4]);
	return 0;
}

static void test_sht41(void)
{
	uint16_t a, b;
	int err = sht41_cmd(0x89, 2, &a, &b);            /* read serial number */

	result("SHT41 (0x44) answers", err == 0);
	if (err) {
		printk("         error %d\n", err);
		return;
	}
	printk("         serial %04x%04x\n", a, b);
	err = sht41_cmd(0xFD, 12, &a, &b);               /* measure, high repeatability */
	if (err == 0) {
		int32_t t_mc = -45000 + (int32_t)((175000LL * a) / 65535);
		int32_t rh_m = -6000 + (int32_t)((125000LL * b) / 65535);

		printk("         %d.%02d C, %d.%01d %% RH\n", t_mc / 1000, (t_mc % 1000) / 10,
		       rh_m / 1000, (rh_m % 1000) / 100);
	}
	result("SHT41 measurement with valid checksums", err == 0);
}

static int bcd(uint8_t v)
{
	return (v >> 4) * 10 + (v & 0x0F);
}

static void test_rv3032(void)
{
	uint8_t t0[8], t1[8], st[3], pmu;
	int err = i2c_burst_read(i2c, RV3032_ADDR, 0x00, t0, sizeof(t0));

	result("RV-3032 RTC (0x51) answers", err == 0);
	if (err) {
		printk("         error %d\n", err);
		return;
	}
	delay_ms(1500);
	err = i2c_burst_read(i2c, RV3032_ADDR, 0x00, t1, sizeof(t1));
	err = err ? err : i2c_burst_read(i2c, RV3032_ADDR, 0x0D, st, sizeof(st));
	err = err ? err : i2c_burst_read(i2c, RV3032_ADDR, 0xC0, &pmu, 1);
	if (err) {
		result("RV-3032 registers read", false);
		return;
	}
	/* hundredths of a second that passed on the RTC during the 1.5 s pause */
	int hs = ((bcd(t1[2]) * 60 + bcd(t1[1] & 0x7F)) * 100 + bcd(t1[0])) -
		 ((bcd(t0[2]) * 60 + bcd(t0[1] & 0x7F)) * 100 + bcd(t0[0]));
	if (hs < 0) {
		hs += 360000;
	}
	int temp16 = (int8_t)st[2] * 16 + (st[1] >> 4);             /* 12-bit, 0.0625 C per step */

	printk("         time 20%02d-%02d-%02d %02d:%02d:%02d, status 0x%02x%s%s, backup setting 0x%02x\n",
	       bcd(t1[7]), bcd(t1[6] & 0x1F), bcd(t1[5] & 0x3F), bcd(t1[3] & 0x3F), bcd(t1[2] & 0x7F),
	       bcd(t1[1] & 0x7F), st[0], (st[0] & 0x02) ? " (power-on flag set: time was never set)" : "",
	       (st[0] & 0x01) ? " (voltage-low flag)" : "", pmu);
	printk("         RTC temperature %d.%02d C; RTC counted %d.%02d s during a 1.50 s pause\n",
	       temp16 / 16, ((temp16 % 16) * 100) / 16, hs / 100, hs % 100);
	result("RV-3032 clock is counting", hs >= 140 && hs <= 165);
}

static void test_rt6160(void)
{
	uint8_t r[5];
	int err = i2c_burst_read(i2c, RT6160_ADDR, 0x01, r, sizeof(r));

	result("RT6160A regulator (0x75) answers", err == 0);
	if (err) {
		printk("         error %d\n", err);
		return;
	}
	printk("         control 0x%02x, status 0x%02x, device id 0x%02x, VOUT1 0x%02x, VOUT2 0x%02x\n",
	       r[0], r[1], r[2], r[3], r[4]);
	printk("         VOUT1 setting = %d mV (2025 mV + 25 mV per step)\n", 2025 + 25 * (r[3] & 0x7F));
}

static void test_i2c(void)
{
	printk("I2C devices (SDA P1.07, SCL P1.08)\n");
	if (!device_is_ready(i2c)) {
		result("I2C bus driver ready", false);
		return;
	}
	test_sht41();
	test_rv3032();
	test_rt6160();
}

/* ---------------------------------------------------------------- SPI: FRAM and display */

static bool spi_ready;

static void spi_pins_init(void)
{
	spi_ready = device_is_ready(spi) &&
		    gpio_pin_configure_dt(&epd_cs, GPIO_OUTPUT_INACTIVE) == 0 &&
		    gpio_pin_configure_dt(&fram_cs, GPIO_OUTPUT_INACTIVE) == 0 &&
		    gpio_pin_configure_dt(&epd_dc, GPIO_OUTPUT_INACTIVE) == 0 &&
		    gpio_pin_configure_dt(&epd_reset, GPIO_OUTPUT_INACTIVE) == 0 &&
		    gpio_pin_configure_dt(&epd_busy, GPIO_INPUT) == 0;
}

/* One chip-select frame: send hdr, then send data (if any), then read rx (if any) */
static int spi_frame(const struct gpio_dt_spec *cs, const uint8_t *hdr, size_t hdr_len,
		     const uint8_t *data, size_t data_len, uint8_t *rx, size_t rx_len)
{
	struct spi_buf txb[2] = {
		{ .buf = (void *)hdr, .len = hdr_len },
		{ .buf = (void *)data, .len = data_len },
	};
	struct spi_buf rxb[2] = {
		{ .buf = NULL, .len = hdr_len + data_len },
		{ .buf = rx, .len = rx_len },
	};
	const struct spi_buf_set tx = { .buffers = txb, .count = data_len ? 2 : 1 };
	const struct spi_buf_set rxs = { .buffers = rxb, .count = 2 };

	gpio_pin_set_dt(cs, 1);
	int err = spi_transceive(spi, &spi_cfg, &tx, rx_len ? &rxs : NULL);

	gpio_pin_set_dt(cs, 0);
	return err;
}

/* ---- FRAM: MB85RS256B, 32 KB, 16-bit address */

#define FRAM_SIZE        0x8000U
#define FRAM_BLOCK       256U
/* Everything this firmware keeps is in 0x0000-0x1FFF. To the clock firmware that is part of its frame
 * buffer, which it checks and redraws; from 0x3B00 on the FRAM holds the clock's settings and its
 * history of readings (clock/src/fram_map.h), which nothing here may overwrite.
 */
#define FRAM_COUNTER_AT  0x1FF0U                 /* "SEI1" + 32-bit boot counter, kept between boots */

static int fram_read(uint16_t addr, uint8_t *buf, size_t len)
{
	const uint8_t hdr[3] = { 0x03, addr >> 8, addr & 0xFF };

	return spi_frame(&fram_cs, hdr, sizeof(hdr), NULL, 0, buf, len);
}

static int fram_write(uint16_t addr, const uint8_t *buf, size_t len)
{
	const uint8_t wren = 0x06;                   /* write-enable latch clears after every write */
	const uint8_t hdr[3] = { 0x02, addr >> 8, addr & 0xFF };
	int err = spi_frame(&fram_cs, &wren, 1, NULL, 0, NULL, 0);

	return err ? err : spi_frame(&fram_cs, hdr, sizeof(hdr), buf, len, NULL, 0);
}

static uint8_t fram_pattern(uint32_t addr)       /* different in every block and position */
{
	uint32_t x = addr * 2654435761U;

	return (uint8_t)(x >> 24) ^ (uint8_t)(x >> 11);
}

static void test_fram(void)
{
	static uint8_t orig[FRAM_BLOCK], wr[FRAM_BLOCK], rd[FRAM_BLOCK];
	const uint8_t rdid = 0x9F, rdsr = 0x05;
	uint8_t id[4] = { 0 }, status = 0xFF;
	uint32_t errors = 0, counter = 0;
	int err;

	printk("FRAM (SPI: SCK P2.01, MOSI P2.02, MISO P2.04, CS P2.06)\n");
	if (!spi_ready) {
		result("SPI bus and pins ready", false);
		return;
	}
	err = spi_frame(&fram_cs, &rdid, 1, NULL, 0, id, sizeof(id));
	err = err ? err : spi_frame(&fram_cs, &rdsr, 1, NULL, 0, &status, 1);
	printk("         ID %02x %02x %02x %02x, status 0x%02x\n", id[0], id[1], id[2], id[3], status);
	result("FRAM answers with Fujitsu's ID (04 7f)", err == 0 && id[0] == 0x04 && id[1] == 0x7F);

	/* boot counter: shows that data survives resets and power cycles */
	uint8_t c[8];

	err = fram_read(FRAM_COUNTER_AT, c, sizeof(c));
	if (err == 0 && memcmp(c, "SEI1", 4) == 0) {
		counter = sys_get_le32(&c[4]);
	}
	counter++;
	memcpy(c, "SEI1", 4);
	sys_put_le32(counter, &c[4]);
	err = err ? err : fram_write(FRAM_COUNTER_AT, c, sizeof(c));
	err = err ? err : fram_read(FRAM_COUNTER_AT, rd, sizeof(c));
	printk("         boot counter %u%s\n", counter, counter == 1 ? " (first run)" : " (kept from the last boot)");
	result("FRAM boot counter written and read back", err == 0 && memcmp(c, rd, sizeof(c)) == 0);

	/* address lines: a different value at every power-of-two address must not overwrite another */
	uint8_t saved[16], marks[16];

	for (int i = 0; i < 16 && !err; i++) {
		err = fram_read(i ? BIT(i - 1) : 0, &saved[i], 1);
	}
	for (int i = 0; i < 16 && !err; i++) {
		marks[i] = 0xA0 + i;
		err = fram_write(i ? BIT(i - 1) : 0, &marks[i], 1);
	}
	for (int i = 0; i < 16 && !err; i++) {
		err = fram_read(i ? BIT(i - 1) : 0, rd, 1);
		errors += (rd[0] != marks[i]);
	}
	for (int i = 0; i < 16 && !err; i++) {
		err = fram_write(i ? BIT(i - 1) : 0, &saved[i], 1);
	}
	result("FRAM address lines (16 addresses stay distinct)", err == 0 && errors == 0);

	/* every byte: pattern, inverted pattern, then the original contents back */
	errors = 0;
	for (uint32_t a = 0; a < FRAM_SIZE && !err; a += FRAM_BLOCK) {
		err = fram_read(a, orig, FRAM_BLOCK);
		for (int pass = 0; pass < 2 && !err; pass++) {
			for (uint32_t i = 0; i < FRAM_BLOCK; i++) {
				wr[i] = fram_pattern(a + i) ^ (pass ? 0xFF : 0x00);
			}
			err = fram_write(a, wr, FRAM_BLOCK);
			err = err ? err : fram_read(a, rd, FRAM_BLOCK);
			for (uint32_t i = 0; i < FRAM_BLOCK; i++) {
				errors += (rd[i] != wr[i]);
			}
		}
		err = err ? err : fram_write(a, orig, FRAM_BLOCK);
		err = err ? err : fram_read(a, rd, FRAM_BLOCK);
		errors += (memcmp(rd, orig, FRAM_BLOCK) != 0);
	}
	if (err || errors) {
		printk("         bus error %d, %u wrong bytes\n", err, errors);
	}
	result("FRAM all 32768 bytes written and read back, contents restored", err == 0 && errors == 0);
}

/* ---- display: Waveshare 4.2" e-Paper V2 (SSD1683), 400 x 300, black / white */

#define EPD_W      400
#define EPD_H      300
#define EPD_BYTES  (EPD_W / 8 * EPD_H)

static uint8_t frame[EPD_BYTES];                 /* 1 = white, 0 = black, bit 7 = leftmost pixel */

static void px(int x, int y)                     /* set one pixel black */
{
	if (x >= 0 && x < EPD_W && y >= 0 && y < EPD_H) {
		frame[y * (EPD_W / 8) + x / 8] &= ~(0x80 >> (x % 8));
	}
}

static void fill(int x0, int y0, int w, int h)
{
	for (int y = y0; y < y0 + h; y++) {
		for (int x = x0; x < x0 + w; x++) {
			px(x, y);
		}
	}
}

static void draw_test_picture(void)
{
	memset(frame, 0xFF, sizeof(frame));
	for (int x = 0; x < EPD_W; x++) {                /* 1-pixel frame on the very edge */
		px(x, 0); px(x, EPD_H - 1);
	}
	for (int y = 0; y < EPD_H; y++) {
		px(0, y); px(EPD_W - 1, y);
	}
	for (int x = 0; x < EPD_W; x++) {                /* both diagonals */
		px(x, x * (EPD_H - 1) / (EPD_W - 1));
		px(x, (EPD_H - 1) - x * (EPD_H - 1) / (EPD_W - 1));
	}
	fill(8, 8, 48, 48);                              /* solid square marks the first-pixel corner */
	fill(64, 8, 24, 8);                              /* short bar next to it, along the first rows */
	for (int i = 0, x = 150; i < 4; i++) {           /* vertical lines 1, 2, 4, 8 pixels wide */
		fill(x, 16, 1 << i, 60);
		x += (1 << i) + 12;
	}
	for (int i = 0, y = 110; i < 4; i++) {           /* horizontal lines 1, 2, 4, 8 pixels high */
		fill(24, y, 60, 1 << i);
		y += (1 << i) + 12;
	}
	for (int y = 0; y < 96; y++) {                   /* checkerboard, 8-pixel squares, last corner */
		for (int x = 0; x < 96; x++) {
			if (((x / 8) + (y / 8)) % 2) {
				px(EPD_W - 104 + x, EPD_H - 104 + y);
			}
		}
	}
	for (int y = 0; y < 60; y++) {                   /* fine 1-pixel checkerboard: looks mid-grey */
		for (int x = 0; x < 60; x++) {
			if ((x + y) % 2) {
				px(300 + x, 16 + y);
			}
		}
	}
}

static int epd_cmd(uint8_t cmd, const uint8_t *data, size_t len)
{
	gpio_pin_set_dt(&epd_dc, 0);
	int err = spi_frame(&epd_cs, &cmd, 1, NULL, 0, NULL, 0);

	gpio_pin_set_dt(&epd_dc, 1);
	if (!err && len) {
		err = spi_frame(&epd_cs, data, len, NULL, 0, NULL, 0);
	}
	return err;
}

/* Wait until BUSY is low. Returns the time waited in ms, or -ETIMEDOUT. */
static int epd_wait_idle(int timeout_ms)
{
	int ms = 0;

	while (gpio_pin_get_dt(&epd_busy) == 1) {
		if (ms >= timeout_ms) {
			return -ETIMEDOUT;
		}
		delay_ms(5);
		ms += 5;
	}
	return ms;
}

/* Initialise the panel, show frame[] with a full refresh, put the panel to sleep.
 * Returns the refresh time in ms, -EIO (bus), -ENODEV (BUSY never rose: no panel) or -ETIMEDOUT.
 */
static int epd_show(void)
{
	int err, busy_ms, rise_ms = 0;

	gpio_pin_set_dt(&epd_reset, 1);                  /* hardware reset */
	delay_ms(10);
	gpio_pin_set_dt(&epd_reset, 0);
	delay_ms(20);
	if (epd_wait_idle(2000) < 0) {
		return -ETIMEDOUT;
	}
	err = epd_cmd(0x12, NULL, 0);                    /* software reset */
	delay_ms(10);
	if (epd_wait_idle(2000) < 0) {
		return -ETIMEDOUT;
	}
	err = err ? err : epd_cmd(0x18, (const uint8_t[]){ 0x80 }, 1);                /* internal temperature sensor */
	err = err ? err : epd_cmd(0x21, (const uint8_t[]){ 0x40, 0x00 }, 2);          /* display update control */
	err = err ? err : epd_cmd(0x3C, (const uint8_t[]){ 0x05 }, 1);                /* border waveform */
	err = err ? err : epd_cmd(0x11, (const uint8_t[]){ 0x03 }, 1);                /* x and y increment */
	err = err ? err : epd_cmd(0x44, (const uint8_t[]){ 0x00, (EPD_W - 1) >> 3 }, 2);
	err = err ? err : epd_cmd(0x45, (const uint8_t[]){ 0x00, 0x00, (EPD_H - 1) & 0xFF, (EPD_H - 1) >> 8 }, 4);
	for (int ram = 0; ram < 2 && !err; ram++) {      /* new picture (0x24) and "previous" picture (0x26) */
		err = epd_cmd(0x4E, (const uint8_t[]){ 0x00 }, 1);
		err = err ? err : epd_cmd(0x4F, (const uint8_t[]){ 0x00, 0x00 }, 2);
		err = err ? err : epd_cmd(ram ? 0x26 : 0x24, frame, sizeof(frame));
	}
	err = err ? err : epd_cmd(0x22, (const uint8_t[]){ 0xF7 }, 1);                /* full refresh sequence */
	err = err ? err : epd_cmd(0x20, NULL, 0);                                     /* go */
	if (err) {
		return -EIO;
	}
	while (gpio_pin_get_dt(&epd_busy) == 0 && rise_ms < 300) {                    /* refresh must raise BUSY */
		k_busy_wait(1000);
		rise_ms++;
	}
	if (rise_ms >= 300) {
		return -ENODEV;
	}
	busy_ms = epd_wait_idle(30000);
	if (busy_ms >= 0) {
		epd_cmd(0x10, (const uint8_t[]){ 0x01 }, 1);                          /* deep sleep: high voltages off */
	}
	return busy_ms;
}

static void test_display(void)
{
	printk("Display (Waveshare 4.2\" V2: CS P2.05, DC P2.00, RST P2.03, BUSY P0.00)\n");
	if (!spi_ready) {
		result("SPI bus and pins ready", false);
		return;
	}
	draw_test_picture();
	int ms = epd_show();

	result("picture sent to the display controller", ms != -EIO);
	if (ms == -EIO) {
		return;
	}
	result("display answers (BUSY goes high during the refresh)", ms != -ENODEV);
	if (ms == -ENODEV) {
		printk("         no display connected, or the flex is not fully in J2\n");
		return;
	}
	result("refresh finishes", ms >= 0);
	if (ms >= 0) {
		printk("         refresh took %d ms\n", ms);
		printk("         look at the screen: frame on the edge, two diagonals, a solid square in the first\n"
		       "         corner, line sets 1/2/4/8 pixels wide, a grey patch, a checkerboard in the last corner\n");
	}
}

/* Seven-segment digits drawn from rectangles (no font needed): segment length len, thickness t */
static void draw_digit(int x, int y, int len, int t, int digit)
{
	static const uint8_t seg[10] = { 0x3F, 0x06, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 0x07, 0x7F, 0x6F };
	uint8_t m = seg[digit % 10];

	if (m & 0x01) { fill(x + t, y, len, t); }                        /* a: top */
	if (m & 0x02) { fill(x + t + len, y + t, t, len); }              /* b: upper right */
	if (m & 0x04) { fill(x + t + len, y + 2 * t + len, t, len); }    /* c: lower right */
	if (m & 0x08) { fill(x + t, y + 2 * t + 2 * len, len, t); }      /* d: bottom */
	if (m & 0x10) { fill(x, y + 2 * t + len, t, len); }              /* e: lower left */
	if (m & 0x20) { fill(x, y + t, t, len); }                        /* f: upper left */
	if (m & 0x40) { fill(x + t, y + t + len, len, t); }              /* g: middle */
}

/* Wake counter (3 big digits), battery voltage as V.VV (small digits, left) and, if pct >= 0,
 * the charging share in percent (small digits, right)
 */
static void draw_cycle_screen(unsigned int count, int32_t mv, int pct)
{
	const int L = 60, T = 14, l = 24, t = 6;
	int cv = (mv + 5) / 10;                          /* centivolts */

	memset(frame, 0xFF, sizeof(frame));
	for (int i = 0; i < 3; i++) {
		static const int div[3] = { 100, 10, 1 };

		draw_digit(48 + i * (L + 2 * T + 20), 30, L, T, (count / div[i]) % 10);
	}
	draw_digit(48, 215, l, t, (cv / 100) % 10);
	fill(48 + l + 2 * t + 6, 215 + 2 * l + 2 * t, t, t);             /* decimal point */
	draw_digit(48 + l + 2 * t + 18, 215, l, t, (cv / 10) % 10);
	draw_digit(48 + 2 * (l + 2 * t) + 28, 215, l, t, cv % 10);
	for (int i = 0; pct >= 0 && i < 3; i++) {
		static const int div[3] = { 100, 10, 1 };

		draw_digit(244 + i * (l + 2 * t + 10), 215, l, t, (pct / div[i]) % 10);
	}
}

/* ---------------------------------------------------------------- battery and power */

static bool power_ready;

static void power_pins_init(void)
{
	power_ready = gpio_pin_configure_dt(&tpl_done, GPIO_OUTPUT_INACTIVE) == 0 &&
		      gpio_pin_configure_dt(&bat_meas_en, GPIO_OUTPUT_INACTIVE) == 0 &&
		      gpio_pin_configure_dt(&usb_det, GPIO_INPUT) == 0 &&
		      gpio_pin_configure_dt(&batt_conn, GPIO_INPUT) == 0 &&
		      gpio_pin_configure_dt(&chg, GPIO_INPUT) == 0 &&
		      gpio_pin_configure_dt(&rtc_int, GPIO_INPUT) == 0 &&
		      adc_is_ready_dt(&vbat_adc) && adc_channel_setup_dt(&vbat_adc) == 0;
}

static bool usb_present(void)
{
	return gpio_pin_get_dt(&usb_det) == 1;
}

/* Battery terminal voltage in mV: divider on for 10 ms, then n calibrated 16x oversampled readings */
static int vbat_avg_mv(int n, int32_t *mv)
{
	int16_t raw = 0;
	struct adc_sequence seq = { .buffer = &raw, .buffer_size = sizeof(raw), .calibrate = true };
	int32_t sum = 0, v;
	int err = 0;

	adc_sequence_init_dt(&vbat_adc, &seq);
	gpio_pin_set_dt(&bat_meas_en, 1);
	delay_ms(10);
	for (int i = 0; i < n && !err; i++) {
		err = adc_read_dt(&vbat_adc, &seq);
		seq.calibrate = false;
		v = raw;
		adc_raw_to_millivolts_dt(&vbat_adc, &v);
		sum += v * 2;                           /* 1:2 divider */
	}
	gpio_pin_set_dt(&bat_meas_en, 0);
	if (!err) {
		*mv = sum / n;
	}
	return err;
}

/* Share of 10 ms status samples in which the harvester's status line is active, in percent */
static int chg_percent(int samples)
{
	int active = 0;

	for (int i = 0; i < samples; i++) {
		active += (gpio_pin_get_dt(&chg) == 1) ? 1 : 0;
		delay_ms(10);
	}
	return active * 100 / samples;
}

static void test_battery(void)
{
	int32_t mv = 0;

	printk("Battery and power\n");
	if (!power_ready) {
		result("power pins and ADC ready", false);
		return;
	}
	int err = vbat_avg_mv(4, &mv);

	printk("         battery terminal %d mV (with no battery fitted this is the harvester's output)\n", mv);
	result("battery voltage reads between 2.5 and 4.4 V", err == 0 && mv > 2500 && mv < 4400);
	printk("         USB power %s; harvester says: battery %s, status line active %d %% of the time (0.5 s)\n",
	       usb_present() ? "present" : "absent", gpio_pin_get_dt(&batt_conn) ? "connected" : "not connected",
	       chg_percent(50));
}

/* Seconds since 2000-01-01 on the RTC (it counts from power-on if the time was never set) */
static int rtc_now(uint32_t *secs)
{
	static const uint16_t cum[12] = { 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334 };
	uint8_t t[7];

	if (i2c_burst_read(i2c, RV3032_ADDR, 0x01, t, sizeof(t))) {
		return -EIO;
	}
	uint32_t y = bcd(t[6]), mo = bcd(t[5] & 0x1F), d = bcd(t[4] & 0x3F);
	uint32_t days = y * 365 + (y + 3) / 4 + cum[(mo - 1) % 12] + (d - 1) + ((y % 4 == 0 && mo > 2) ? 1 : 0);

	*secs = ((days * 24 + bcd(t[2] & 0x3F)) * 60 + bcd(t[1] & 0x7F)) * 60 + bcd(t[0] & 0x7F);
	return 0;
}

/* Tell the wake timer we are done. On battery the 3.3 V rail drops and this never returns;
 * with USB plugged in the rail is held on and it returns false.
 */
static bool power_down(void)
{
	gpio_pin_set_dt(&tpl_done, 1);
	k_busy_wait(500000);
	gpio_pin_set_dt(&tpl_done, 0);
	return false;
}

/* ---- RTC alarm (RV-3032): status 0Dh bit 3 = AF, control 2 11h bit 3 = AIE, alarm registers 08h-0Ah */

static int rtc_alarm_off(void)
{
	uint8_t v;

	if (i2c_reg_read_byte(i2c, RV3032_ADDR, 0x11, &v) || i2c_reg_write_byte(i2c, RV3032_ADDR, 0x11, v & ~0x08) ||
	    i2c_reg_read_byte(i2c, RV3032_ADDR, 0x0D, &v) || i2c_reg_write_byte(i2c, RV3032_ADDR, 0x0D, v & ~0x08)) {
		return -EIO;
	}
	return 0;
}

/* Alarm at the next minute rollover. The alarm only resolves minutes, so the seconds register is
 * rewritten to make that rollover come secs_ahead seconds from now. This moves the RTC's time.
 */
static int rtc_alarm_in(uint8_t secs_ahead)
{
	uint8_t sec = 60 - secs_ahead, min, next, v;

	if (rtc_alarm_off() ||
	    i2c_reg_write_byte(i2c, RV3032_ADDR, 0x01, (uint8_t)((sec / 10) << 4 | (sec % 10))) ||
	    i2c_reg_read_byte(i2c, RV3032_ADDR, 0x02, &min)) {
		return -EIO;
	}
	next = (bcd(min & 0x7F) + 1) % 60;

	const uint8_t alarm[3] = { (uint8_t)((next / 10) << 4 | (next % 10)), 0x80, 0x80 };   /* minutes only */

	if (i2c_burst_write(i2c, RV3032_ADDR, 0x08, alarm, sizeof(alarm)) ||
	    i2c_reg_read_byte(i2c, RV3032_ADDR, 0x11, &v) || i2c_reg_write_byte(i2c, RV3032_ADDR, 0x11, v | 0x08)) {
		return -EIO;
	}
	return 0;
}

/* On USB power: does an alarm set the flag and pull the line that the processor sees? */
static bool test_rtc_alarm(void)
{
	uint8_t st = 0;
	int ms = 0;

	printk("RTC alarm (RTC INT -> Q18 -> Q21 -> P0.01)\n");
	if (!power_ready || !device_is_ready(i2c)) {
		result("pins and I2C ready", false);
		return false;
	}
	bool idle = rtc_alarm_off() == 0 && gpio_pin_get_dt(&rtc_int) == 0;

	result("alarm line idle with no alarm pending", idle);
	if (rtc_alarm_in(3)) {
		result("alarm programmed", false);
		return false;
	}
	while (gpio_pin_get_dt(&rtc_int) == 0 && ms < 6000) {
		delay_ms(10);
		ms += 10;
	}
	i2c_reg_read_byte(i2c, RV3032_ADDR, 0x0D, &st);
	bool fired = ms < 6000 && (st & 0x08);

	result("alarm fires and reaches the processor", fired);
	if (fired) {
		printk("         line went active %d ms after programming an alarm 3 s ahead\n", ms);
	}
	rtc_alarm_off();
	delay_ms(20);
	bool released = gpio_pin_get_dt(&rtc_int) == 0;

	result("line releases when the alarm flag is cleared", released);
	return idle && fired && released;
}

/* ---- power-down / wake cycle test: state and log live in the FRAM, below the boot counter */

#define CYC_AT         0x1E00U
#define CYC_LOG_AT     0x1E10U
#define CYC_MAX        32
#define CYC_F_BTN      0x07     /* buttons held when the firmware started */
#define CYC_F_ALARM    0x08     /* RTC alarm flag was set at this wake */
#define CYC_F_UNPLUG   0x10     /* entry written when USB was removed, not a wake */
#define CYC_F_INT      0x20     /* RTC alarm line was active at this wake */
#define CYC_MODE_TIMER 0        /* wake by the TPL5111 timer or a button */
#define CYC_MODE_ALARM 1        /* wake by an RTC alarm programmed before every power-down */
#define CYC_MODE_SOLAR 2        /* timer wake; also log how much of the time the harvester is charging */
#define CYC_MODE_TREND 3        /* timer wake; store only the battery voltage, display every 10th wake */
#define TREND_AT       0x0000U  /* 16-bit mV per wake, up to TREND_MAX samples (64 hours) */
#define TREND_MAX      ((CYC_AT - TREND_AT) / 2)
#define CYC_ALARM_S    20       /* alarm this many seconds after it is programmed */

struct cyc_hdr {
	uint8_t magic[4];           /* "PCY1" */
	uint8_t armed;
	uint8_t count;              /* entries so far (may exceed the log size) */
	uint8_t mode;
	uint8_t count_hi;           /* trend mode: high byte of the sample count */
	uint32_t t_arm;             /* RTC seconds when the test was armed (trend mode: when USB was removed) */
	uint32_t t_down;            /* RTC seconds at the last power-down request */
} __packed;

struct cyc_entry {
	uint32_t t;                 /* RTC seconds */
	uint16_t vbat_mv;
	uint8_t flags;
	uint8_t chg_pct;            /* solar mode: share of status samples that said "charging" */
	uint16_t awake_ms;          /* run time of this wake when it asked to power down */
	uint16_t off_s;             /* RTC seconds between the last power-down request and this wake */
} __packed;

static uint8_t boot_buttons;        /* sampled first thing in main() */

static bool cyc_load(struct cyc_hdr *h)
{
	if (!spi_ready || fram_read(CYC_AT, (uint8_t *)h, sizeof(*h)) || memcmp(h->magic, "PCY1", 4) != 0) {
		memset(h, 0, sizeof(*h));
		memcpy(h->magic, "PCY1", 4);
		return false;
	}
	return true;
}

/* One wake of the cycle: measure, show, log, power down. Returns only if the board stayed powered. */
static void cyc_wake(struct cyc_hdr *h, uint8_t flags)
{
	struct cyc_entry e = { .flags = flags | (boot_buttons & CYC_F_BTN) };
	uint32_t now = 0;
	int32_t mv = 0;
	uint8_t st = 0;
	int pct = -1;

	rtc_now(&now);
	e.t = now;
	e.off_s = (flags & CYC_F_UNPLUG) ? 0 : (uint16_t)MIN(now - h->t_down, 65535U);
	if (h->mode == CYC_MODE_ALARM) {
		if (i2c_reg_read_byte(i2c, RV3032_ADDR, 0x0D, &st) == 0 && (st & 0x08)) {
			e.flags |= CYC_F_ALARM;
		}
		if (gpio_pin_get_dt(&rtc_int) == 1) {
			e.flags |= CYC_F_INT;
		}
		rtc_alarm_in(CYC_ALARM_S);              /* clears the flag; next alarm before the timer's minute */
	}
	if (h->mode == CYC_MODE_SOLAR) {
		pct = chg_percent(50);
		e.chg_pct = (uint8_t)pct;
	}
	vbat_avg_mv(8, &mv);
	e.vbat_mv = (uint16_t)mv;
	draw_cycle_screen(h->count + ((flags & CYC_F_UNPLUG) ? 0 : 1), mv, pct);
	epd_show();
	e.awake_ms = (uint16_t)MIN(k_uptime_get_32(), 65535U);
	if (h->count < CYC_MAX) {
		fram_write(CYC_LOG_AT + h->count * sizeof(e), (const uint8_t *)&e, sizeof(e));
	}
	if (h->count < 255) {
		h->count++;
	}
	rtc_now(&now);
	h->t_down = now;
	fram_write(CYC_AT, (const uint8_t *)h, sizeof(*h));
	power_down();
}

/* One wake of the trend run: read the battery, store it, power down. No self-tests, no radio, and the
 * display only on the first sample and every 10th, so the run barely loads the battery.
 */
static void trend_wake(struct cyc_hdr *h, bool unplug)
{
	unsigned int n = h->count | (h->count_hi << 8);
	uint32_t now = 0;
	int32_t mv = 0;
	uint8_t b[2];

	vbat_avg_mv(16, &mv);
	rtc_now(&now);
	if (unplug || n == 0) {
		h->t_arm = now;
	}
	h->t_down = now;
	if (n < TREND_MAX) {
		sys_put_le16((uint16_t)mv, b);
		fram_write(TREND_AT + 2 * n, b, sizeof(b));
	}
	if (n % 10 == 0) {
		draw_cycle_screen(n, mv, -1);
		epd_show();
	}
	if (n < 65535) {
		n++;
	}
	h->count = n & 0xFF;
	h->count_hi = n >> 8;
	fram_write(CYC_AT, (const uint8_t *)h, sizeof(*h));
	power_down();
}

static int trend_sample(unsigned int i)
{
	uint8_t b[2];

	return fram_read(TREND_AT + 2 * i, b, sizeof(b)) ? -1 : sys_get_le16(b);
}

static void trend_report(struct cyc_hdr *h)
{
	unsigned int n = MIN((unsigned int)(h->count | (h->count_hi << 8)), TREND_MAX);
	uint32_t secs = h->t_down - h->t_arm;

	printk("Battery-voltage trend: %u samples over %u min %u s (one per wake, about a minute apart)\n", n,
	       secs / 60, secs % 60);
	if (n < 2) {
		printk("  not enough samples\n");
	} else {
		unsigned int step = MAX(1U, (n + 23) / 24), mid = n / 2;
		int first = trend_sample(0), last = trend_sample(n - 1), half = trend_sample(mid);

		for (unsigned int i = 0; i < n; i += step) {
			printk("  sample %3u (about %3u min): %d mV\n", i, (unsigned int)((uint64_t)secs * i / (n - 1) / 60),
			       trend_sample(i));
		}
		printk("  first %d mV, middle %d mV, last %d mV: %+d mV overall, %+d mV in the second half\n", first, half,
		       last, last - first, last - half);
		printk("  (a battery that was just charging on USB settles downwards for the first 10 to 20 minutes)\n");
	}
	h->armed = 0;
	fram_write(CYC_AT, (const uint8_t *)h, sizeof(*h));
}

static void cyc_report(struct cyc_hdr *h)
{
	struct cyc_entry e;
	int n = MIN(h->count, CYC_MAX), wakes = 0, alarm_wakes = 0, chg_wakes = 0, mv_first = 0, mv_last = 0;
	bool alarm = h->mode == CYC_MODE_ALARM, solar = h->mode == CYC_MODE_SOLAR;

	if (h->mode == CYC_MODE_TREND) {
		trend_report(h);
		return;
	}

	printk("Power-down / wake cycle report, %s (%u entries)\n",
	       alarm ? "RTC alarm as the wake source" : solar ? "solar check" : "timer and buttons", h->count);
	for (int i = 0; i < n; i++) {
		if (fram_read(CYC_LOG_AT + i * sizeof(e), (uint8_t *)&e, sizeof(e))) {
			break;
		}
		mv_first = mv_first ? mv_first : e.vbat_mv;
		mv_last = e.vbat_mv;
		if (e.flags & CYC_F_UNPLUG) {
			printk("  #%d: USB removed, battery %u mV\n", i, e.vbat_mv);
			continue;
		}
		printk("  #%d: woke after %u s off, battery %u mV, awake %u ms%s%s%s", i, e.off_s, e.vbat_mv,
		       e.awake_ms, (e.flags & 1) ? ", BTN0 held" : "", (e.flags & 2) ? ", BTN1 held" : "",
		       (e.flags & 4) ? ", BTN2 held" : "");
		if (alarm) {
			printk(", alarm flag %s, alarm line %s", (e.flags & CYC_F_ALARM) ? "set" : "clear",
			       (e.flags & CYC_F_INT) ? "active" : "idle");
		}
		if (solar) {
			printk(", status line active %u %% of the time", e.chg_pct);
			chg_wakes += (e.chg_pct >= 50) ? 1 : 0;
		}
		printk("\n");
		wakes++;
		/* an alarm wake comes about CYC_ALARM_S - 2 s after power-down; the timer would take about a minute */
		alarm_wakes += ((e.flags & CYC_F_ALARM) && e.off_s >= 10 && e.off_s <= 30) ? 1 : 0;
	}
	if (alarm) {
		result("RTC alarm woke the board at least twice (10 to 30 s after power-down)", alarm_wakes >= 2);
		rtc_alarm_off();
	} else if (solar) {
		printk("  battery %d mV at the first entry, %d mV at the last (%+d mV)\n", mv_first, mv_last,
		       mv_last - mv_first);
		/* 2026-12-11: on battery this line read active even with the panel covered (0.27 V, harvester
		 * input near 0 V), so it does not show charging. No pass / fail is derived from it.
		 */
		printk("  status line active in %d wakes: NOT proof of charging (it also reads active in the dark)\n",
		       chg_wakes);
	} else {
		result("board powered down and woke again at least twice", wakes >= 2);
	}
	h->armed = 0;
	fram_write(CYC_AT, (const uint8_t *)h, sizeof(*h));
}

static void cyc_arm(struct cyc_hdr *h, uint8_t mode)
{
	uint32_t now = 0;

	memcpy(h->magic, "PCY1", 4);
	h->armed = 1;
	h->count = 0;
	h->count_hi = 0;
	h->mode = mode;
	rtc_now(&now);
	h->t_arm = now;
	h->t_down = now;
	if (fram_write(CYC_AT, (const uint8_t *)h, sizeof(*h))) {
		printk("could not write the FRAM\n");
		h->armed = 0;
		return;
	}
	printk("Power-down test armed (%s). With the battery connected, unplug USB now.\n"
	       "The display shows a wake counter and the battery voltage; the board powers down and wakes\n"
	       "%s. After a few wakes plug USB back in and type 'r' for the report.\n",
	       mode == CYC_MODE_ALARM ? "RTC alarm" : mode == CYC_MODE_SOLAR ? "solar check" :
	       mode == CYC_MODE_TREND ? "battery-voltage trend" : "timer and buttons",
	       mode == CYC_MODE_ALARM ? "by RTC alarm about every 20 s (the timer alone would take a minute)"
				      : "about every minute, or at once when you press a button");
	if (mode == CYC_MODE_TREND) {
		printk("Trend run: the display only updates on the first sample and every 10th wake (wake number\n"
		       "and battery voltage). Leave it for 30 minutes or more.\n");
	}
	if (mode == CYC_MODE_SOLAR) {
		printk("Solar check: the number at the bottom right is the share of time the harvester's status\n"
		       "line is active. On battery it has read 100 even with the panel covered, so it is not\n"
		       "proof of charging.\n");
	}
}

/* ---------------------------------------------------------------- radio (Bluetooth LE) */

#define RADIO_MAX_SEEN 64

static struct {
	bt_addr_le_t addr;
	int8_t rssi;            /* strongest packet from this device */
	bool answered;          /* it sent a scan response, so it heard our scan request */
} seen[RADIO_MAX_SEEN];
static volatile int n_seen, n_packets;

static void scan_cb(const bt_addr_le_t *addr, int8_t rssi, uint8_t type, struct net_buf_simple *ad)
{
	int i;

	ARG_UNUSED(ad);
	n_packets++;
	for (i = 0; i < n_seen; i++) {
		if (bt_addr_le_eq(&seen[i].addr, addr)) {
			break;
		}
	}
	if (i == n_seen) {
		if (n_seen >= RADIO_MAX_SEEN) {
			return;
		}
		bt_addr_le_copy(&seen[i].addr, addr);
		seen[i].rssi = rssi;
		seen[i].answered = false;
		n_seen++;
	}
	seen[i].rssi = MAX(seen[i].rssi, rssi);
	if (type == BT_GAP_ADV_TYPE_SCAN_RSP) {
		seen[i].answered = true;
	}
}

static const struct bt_data adv_data[] = {
	BT_DATA_BYTES(BT_DATA_FLAGS, (BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR)),
	BT_DATA(BT_DATA_NAME_COMPLETE, CONFIG_BT_DEVICE_NAME, sizeof(CONFIG_BT_DEVICE_NAME) - 1),
};

static int64_t adv_until;       /* uptime at which the test advertising stops; 0 = not advertising */

static void test_radio(void)
{
	static bool bt_up;
	/* active scan, receiver on all the time: every scannable advertiser gets a scan request from us */
	const struct bt_le_scan_param scan = {
		.type = BT_LE_SCAN_TYPE_ACTIVE,
		.options = BT_LE_SCAN_OPT_NONE,
		.interval = 0x0060,
		.window = 0x0060,
	};
	int err, answered = 0, best = -128, strong = 0;

	printk("Radio (Bluetooth LE, 2.4 GHz chip antenna)\n");
	if (!bt_up) {
		err = bt_enable(NULL);
		result("Bluetooth stack starts", err == 0);
		if (err) {
			printk("         error %d\n", err);
			return;
		}
		bt_up = true;
	}
	if (adv_until) {
		bt_le_adv_stop();
		adv_until = 0;
	}
	n_seen = 0;
	n_packets = 0;
	err = bt_le_scan_start(&scan, scan_cb);
	if (err) {
		result("scan starts", false);
		printk("         error %d\n", err);
		return;
	}
	k_msleep(6000);
	bt_le_scan_stop();

	for (int i = 0; i < n_seen; i++) {
		answered += seen[i].answered ? 1 : 0;
		best = MAX(best, seen[i].rssi);
		strong += (seen[i].rssi >= -70) ? 1 : 0;
	}
	printk("         6 s scan: %d packets from %d devices%s; strongest %d dBm, %d at -70 dBm or better\n",
	       n_packets, n_seen, n_seen >= RADIO_MAX_SEEN ? " (list full)" : "", n_seen ? best : 0, strong);
	printk("         %d devices answered our scan requests\n", answered);
	result("radio receives (advertisers heard)", n_seen > 0);
	result("radio transmits (a device answered our scan request)", answered > 0);

	err = bt_le_adv_start(BT_LE_ADV_CONN_FAST_1, adv_data, ARRAY_SIZE(adv_data), NULL, 0);
	if (err) {
		printk("         advertising did not start (error %d)\n", err);
		return;
	}
	adv_until = k_uptime_get() + 60000;
	printk("         advertising as \"%s\" for 60 s: a phone's Bluetooth scanner app should list it\n",
	       CONFIG_BT_DEVICE_NAME);
}

/* ---------------------------------------------------------------- main */

int main(void)
{
	static struct cyc_hdr cyc;
	nrf_clock_lfclk_t lf_src;
	uint32_t cause = 0;
	uint32_t tick = 0;
	int btn0_was = 1;       /* a button held at start does not trigger */
	int64_t next;

	/* who woke us: only visible while the button is still held */
	for (size_t i = 0; i < ARRAY_SIZE(buttons); i++) {
		if (gpio_is_ready_dt(&buttons[i]) && gpio_pin_configure_dt(&buttons[i], GPIO_INPUT) == 0 &&
		    gpio_pin_get_dt(&buttons[i]) == 1) {
			boot_buttons |= BIT(i);
		}
	}
	if (hwinfo_get_reset_cause(&cause) == 0) {
		hwinfo_clear_reset_cause();
	}
	lf_ok = nrf_clock_is_running(NRF_CLOCK, NRF_CLOCK_DOMAIN_LFCLK, &lf_src);   /* the bootloader starts it */
	spi_pins_init();
	power_pins_init();

	/* armed and on battery: behave like the product (no self-tests), then power down */
	if (cyc_load(&cyc) && cyc.armed && power_ready && !usb_present()) {
		if (cyc.mode == CYC_MODE_TREND) {
			trend_wake(&cyc, false);
		} else {
			cyc_wake(&cyc, 0);
		}
		sys_reboot(SYS_REBOOT_COLD);            /* still powered: USB came back, report after reboot */
	}

	int chg_early = power_ready ? chg_percent(50) : -1;     /* same moment the battery cycle samples it */

	printk("\n*** Solar E-Ink v2 (rev I) bring-up test ***\n");
	printk("nRF54L15, built " __DATE__ " " __TIME__ "\n");
	printk("reset cause 0x%08x\n", cause);
	printk("harvester status line in the first 0.5 s after start: active %d %% of the time\n", chg_early);
	if (cyc.armed) {
		cyc_report(&cyc);
	}

	test_crystals();
	test_i2c();
	test_fram();
	test_battery();
	printk("%s\n", failures ? "*** SOME CHECKS FAILED ***" : "*** all checks passed ***");
	printk("Keys: 'd' or BTN0 = display test, 'x' = radio test, 't' = battery trend run, 's' = solar check, 'p' = power-down test, 'a' = RTC alarm wake test, 'r' = last report, 'b' = battery, 'c' = clock calibration.\n");

	next = k_uptime_get();
	while (1) {
		unsigned char c;

		while (uart_poll_in(console, &c) == 0) {
			printk("rx 0x%02x '%c'\n", c, (c >= 0x20 && c < 0x7f) ? c : '.');
			if (c == 'c') {
				clock_study();
			} else if (c == 'd') {
				test_display();
			} else if (c == 'b') {
				test_battery();
			} else if (c == 'r') {
				cyc_report(&cyc);               /* print the stored log again */
			} else if (c == 's') {
				cyc_arm(&cyc, CYC_MODE_SOLAR);
			} else if (c == 'x') {
				test_radio();
			} else if (c == 'p') {
				cyc_arm(&cyc, CYC_MODE_TIMER);
			} else if (c == 'a') {
				if (test_rtc_alarm()) {
					cyc_arm(&cyc, CYC_MODE_ALARM);
				}
			} else if (c == 't') {
				cyc_arm(&cyc, CYC_MODE_TREND);
			} else if (c == 'w' && cyc.armed) {
				/* rehearsal on USB power: one wake of the cycle; the rail stays on, so reboot */
				if (cyc.mode == CYC_MODE_TREND) {
					trend_wake(&cyc, false);
					trend_wake(&cyc, false);
				} else {
					cyc_wake(&cyc, 0);
				}
				printk("still powered (USB holds the 3.3 V rail on): rebooting for the report\n");
				delay_ms(50);
				sys_reboot(SYS_REBOOT_COLD);
			}
			next = k_uptime_get();
		}

		int b0 = gpio_pin_get_dt(&buttons[0]);

		if (b0 == 1 && btn0_was == 0 && !cyc.armed) {
			test_display();
			next = k_uptime_get();
		}
		btn0_was = b0;

		if (cyc.armed && !usb_present()) {              /* USB was just unplugged */
			delay_ms(50);
			if (!usb_present()) {
				if (cyc.mode == CYC_MODE_TREND) {
					trend_wake(&cyc, true);
				} else {
					cyc_wake(&cyc, CYC_F_UNPLUG);
				}
				sys_reboot(SYS_REBOOT_COLD);
			}
		}

		if (adv_until && k_uptime_get() >= adv_until) {
			bt_le_adv_stop();
			adv_until = 0;
			printk("advertising stopped\n");
		}

		if (k_uptime_get() >= next) {
			next += 1000;
			printk("tick %u  BTN0=%d BTN1=%d BTN2=%d%s\n", tick++,
			       gpio_pin_get_dt(&buttons[0]), gpio_pin_get_dt(&buttons[1]),
			       gpio_pin_get_dt(&buttons[2]), cyc.armed ? "  (power-down test armed: unplug USB)" : "");
		}
		delay_ms(10);
	}
	return 0;
}
