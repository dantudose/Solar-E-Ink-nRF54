#include "board.h"

#include <zephyr/drivers/adc.h>
#include <zephyr/drivers/spi.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/atomic.h>

#define PINS DT_PATH(zephyr_user)

const struct device *const board_i2c = DEVICE_DT_GET(DT_NODELABEL(i2c21));
static const struct device *const spi = DEVICE_DT_GET(DT_NODELABEL(spi00));

const struct gpio_dt_spec board_epd_cs = GPIO_DT_SPEC_GET(PINS, epd_cs_gpios);
const struct gpio_dt_spec board_epd_dc = GPIO_DT_SPEC_GET(PINS, epd_dc_gpios);
const struct gpio_dt_spec board_epd_reset = GPIO_DT_SPEC_GET(PINS, epd_reset_gpios);
const struct gpio_dt_spec board_epd_busy = GPIO_DT_SPEC_GET(PINS, epd_busy_gpios);
const struct gpio_dt_spec board_fram_cs = GPIO_DT_SPEC_GET(PINS, fram_cs_gpios);

static const struct gpio_dt_spec bat_meas_en = GPIO_DT_SPEC_GET(PINS, bat_meas_en_gpios);
static const struct gpio_dt_spec tpl_done = GPIO_DT_SPEC_GET(PINS, tpl_done_gpios);
static const struct gpio_dt_spec usb_det = GPIO_DT_SPEC_GET(PINS, usb_det_gpios);
static const struct gpio_dt_spec batt_conn = GPIO_DT_SPEC_GET(PINS, batt_conn_gpios);
static const struct gpio_dt_spec chg = GPIO_DT_SPEC_GET(PINS, chg_gpios);
static const struct gpio_dt_spec buttons[] = {
	GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios),
	GPIO_DT_SPEC_GET(DT_ALIAS(sw1), gpios),
	GPIO_DT_SPEC_GET(DT_ALIAS(sw2), gpios),
};
static const struct adc_dt_spec vbat_adc = ADC_DT_SPEC_GET(PINS);

/* 8 MHz, mode 0: inside the FRAM's (33 MHz) and the SSD1683's (20 MHz write) limits */
static const struct spi_config spi_cfg = {
	.frequency = 8000000U,
	.operation = SPI_OP_MODE_MASTER | SPI_TRANSFER_MSB | SPI_WORD_SET(8),
};

/* Button presses are collected in the pin interrupt, so none is missed during a display update */
#define DEBOUNCE_MS 20
static struct gpio_callback button_cb[ARRAY_SIZE(buttons)];
static volatile int64_t down_at[ARRAY_SIZE(buttons)];   /* uptime when the button went down; 0 = it is up */
static volatile bool counted[ARRAY_SIZE(buttons)];      /* this press has been reported */
static atomic_t presses;

static void button_edge(const struct device *port, struct gpio_callback *cb, uint32_t pins)
{
	int i = (int)(cb - button_cb);
	int64_t now = k_uptime_get();

	ARG_UNUSED(port);
	ARG_UNUSED(pins);
	if (gpio_pin_get_dt(&buttons[i]) == 1) {
		if (down_at[i] == 0) {
			down_at[i] = MAX(now, 1);
			counted[i] = false;
		}
	} else {
		/* released: a press if it lasted; contact bounce does not */
		if (down_at[i] != 0 && !counted[i] && now - down_at[i] >= DEBOUNCE_MS) {
			atomic_or(&presses, BIT(i));
		}
		down_at[i] = 0;
	}
}

uint8_t board_button_presses(void)
{
	int64_t now = k_uptime_get();

	for (size_t i = 0; i < ARRAY_SIZE(buttons); i++) {
		unsigned int key = irq_lock();

		if (down_at[i] != 0 && !counted[i] && now - down_at[i] >= DEBOUNCE_MS &&
		    gpio_pin_get_dt(&buttons[i]) == 1) {
			counted[i] = true;
			atomic_or(&presses, BIT(i));
		}
		irq_unlock(key);
	}
	return (uint8_t)atomic_clear(&presses);
}

uint32_t board_button_held_ms(int button)
{
	unsigned int key = irq_lock();
	int64_t since = down_at[button];

	irq_unlock(key);
	return since != 0 && gpio_pin_get_dt(&buttons[button]) == 1 ? (uint32_t)(k_uptime_get() - since) : 0;
}

void board_button_inject(uint8_t mask)
{
	atomic_or(&presses, mask);
}

bool board_init(void)
{
	bool ok = device_is_ready(spi) && device_is_ready(board_i2c) && adc_is_ready_dt(&vbat_adc);

	ok = ok && gpio_pin_configure_dt(&tpl_done, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&bat_meas_en, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&usb_det, GPIO_INPUT) == 0;
	ok = ok && gpio_pin_configure_dt(&board_epd_cs, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&board_fram_cs, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&board_epd_dc, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&board_epd_reset, GPIO_OUTPUT_INACTIVE) == 0;
	ok = ok && gpio_pin_configure_dt(&board_epd_busy, GPIO_INPUT) == 0;
	for (size_t i = 0; i < ARRAY_SIZE(buttons); i++) {
		ok = ok && gpio_pin_configure_dt(&buttons[i], GPIO_INPUT) == 0;
		if (gpio_pin_get_dt(&buttons[i]) == 1) {
			down_at[i] = 1;                 /* held at the start (it woke the board): not an event */
			counted[i] = true;
		}
		gpio_init_callback(&button_cb[i], button_edge, BIT(buttons[i].pin));
		ok = ok && gpio_add_callback(buttons[i].port, &button_cb[i]) == 0;
		ok = ok && gpio_pin_interrupt_configure_dt(&buttons[i], GPIO_INT_EDGE_BOTH) == 0;
	}
	ok = ok && adc_channel_setup_dt(&vbat_adc) == 0;
	return ok;
}

bool board_usb_present(void)
{
	return gpio_pin_get_dt(&usb_det) == 1;
}

/* The solar charger's (SPV1050) open-drain status lines. The board has no pull-ups on them: the internal
 * ones are switched on only for the reading (a line held low draws about 0.25 mA through its pull-up).
 */
int board_charger(bool *connected, bool *switching)
{
	int err = gpio_pin_configure_dt(&batt_conn, GPIO_INPUT);

	err = err ? err : gpio_pin_configure_dt(&chg, GPIO_INPUT);
	if (err == 0) {
		k_busy_wait(100);                       /* let the pull-ups lift the lines */
		*connected = gpio_pin_get_dt(&batt_conn) == 1;
		*switching = false;
		/* until the converter is seen switching, for at most 600 ms: longer than the pause in which it samples
		 * the panel (0.3 .. 0.5 s every 12 .. 20 s) and than its pauses between bursts on a weak input
		 */
		for (int i = 0; i < 2400 && !*switching; i++) {
			*switching = gpio_pin_get_dt(&chg) == 1;
			k_busy_wait(250);
		}
	}
	/* not the _dt call: it would keep the pull-up from the devicetree flags */
	gpio_pin_configure(batt_conn.port, batt_conn.pin, GPIO_DISCONNECTED);
	gpio_pin_configure(chg.port, chg.pin, GPIO_DISCONNECTED);
	return err;
}

uint8_t board_buttons(void)
{
	uint8_t mask = 0;

	for (size_t i = 0; i < ARRAY_SIZE(buttons); i++) {
		if (gpio_pin_get_dt(&buttons[i]) == 1) {
			mask |= BIT(i);
		}
	}
	return mask;
}

/* Divider (1:2, 100 k / 100 k, 10 nF) on for 10 ms, then 8 calibrated 16x oversampled readings */
int board_vbat_mv(int32_t *mv)
{
	int16_t raw = 0;
	struct adc_sequence seq = { .buffer = &raw, .buffer_size = sizeof(raw), .calibrate = true };
	int32_t sum = 0, v;
	int err = 0;

	adc_sequence_init_dt(&vbat_adc, &seq);
	gpio_pin_set_dt(&bat_meas_en, 1);
	k_msleep(10);
	for (int i = 0; i < 8 && !err; i++) {
		err = adc_read_dt(&vbat_adc, &seq);
		seq.calibrate = false;
		v = raw;
		adc_raw_to_millivolts_dt(&vbat_adc, &v);
		sum += v * 2;
	}
	gpio_pin_set_dt(&bat_meas_en, 0);
	if (!err) {
		*mv = sum / 8;
	}
	return err;
}

void board_power_down(void)
{
	gpio_pin_set_dt(&tpl_done, 1);
	k_busy_wait(300000);
	gpio_pin_set_dt(&tpl_done, 0);
}

int board_spi(const struct gpio_dt_spec *cs, const uint8_t *hdr, size_t hdr_len,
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

int fram_read(uint16_t addr, uint8_t *buf, size_t len)
{
	const uint8_t hdr[3] = { 0x03, addr >> 8, addr & 0xFF };

	return board_spi(&board_fram_cs, hdr, sizeof(hdr), NULL, 0, buf, len);
}

int fram_write(uint16_t addr, const uint8_t *buf, size_t len)
{
	const uint8_t wren = 0x06;              /* the write-enable latch clears after every write */
	const uint8_t hdr[3] = { 0x02, addr >> 8, addr & 0xFF };
	int err = board_spi(&board_fram_cs, &wren, 1, NULL, 0, NULL, 0);

	return err ? err : board_spi(&board_fram_cs, hdr, sizeof(hdr), buf, len, NULL, 0);
}
