/*
 * Command sequences follow GxEPD2's GxEPD2_420_GDEY042T81 driver (Jean-Marc Zingg, GPL v3) and the
 * power-off findings of LowPowerTemp-main (artifacts/epaper-sleep-investigation.md and
 * partial-refresh-investigation.md): the waveform is loaded first, then the end-of-waveform option
 * EOPT (0x3F) is set to 0x22 (two discharge scans, sequenced VCOM / high-voltage discharge), then the
 * panel is driven. Without that discharge the image shows gray marks once the supply is cut.
 */
#include "epd.h"
#include "board.h"

#include <errno.h>
#include <zephyr/kernel.h>

#define D(...) ((const uint8_t[]){ __VA_ARGS__ })
#define N(...) (sizeof((const uint8_t[]){ __VA_ARGS__ }))
#define CMD(c, ...) cmd(c, D(__VA_ARGS__), N(__VA_ARGS__))

static int cmd(uint8_t c, const uint8_t *data, size_t len)
{
	gpio_pin_set_dt(&board_epd_dc, 0);
	int err = board_spi(&board_epd_cs, &c, 1, NULL, 0, NULL, 0);

	gpio_pin_set_dt(&board_epd_dc, 1);
	if (!err && len) {
		err = board_spi(&board_epd_cs, data, len, NULL, 0, NULL, 0);
	}
	return err;
}

static int cmd0(uint8_t c)
{
	return cmd(c, NULL, 0);
}

/* Wait until BUSY is low. Returns the time waited in ms, or -ETIMEDOUT. */
static int wait_idle(int timeout_ms)
{
	int64_t t0 = k_uptime_get();

	while (gpio_pin_get_dt(&board_epd_busy) == 1) {
		if (k_uptime_get() - t0 >= timeout_ms) {
			return -ETIMEDOUT;
		}
		k_msleep(2);
	}
	return (int)(k_uptime_get() - t0);
}

static int init(void)
{
	int err;

	gpio_pin_set_dt(&board_epd_reset, 0);
	k_msleep(10);
	gpio_pin_set_dt(&board_epd_reset, 1);           /* hardware reset */
	k_msleep(10);
	gpio_pin_set_dt(&board_epd_reset, 0);
	k_msleep(10);
	if (wait_idle(1000) < 0) {
		return -ETIMEDOUT;
	}
	err = cmd0(0x12);                               /* software reset */
	k_msleep(10);
	if (wait_idle(1000) < 0) {
		return -ETIMEDOUT;
	}
	err = err ? err : CMD(0x01, 0x2B, 0x01, 0x00);  /* 300 gate lines */
	err = err ? err : CMD(0x3C, 0x01);              /* border waveform */
	err = err ? err : CMD(0x18, 0x80);              /* internal temperature sensor */
	err = err ? err : CMD(0x11, 0x03);              /* x and y increment */
	err = err ? err : CMD(0x44, 0x00, (EPD_W - 1) / 8);
	err = err ? err : CMD(0x45, 0x00, 0x00, (EPD_H_PX - 1) & 0xFF, (EPD_H_PX - 1) >> 8);
	return err ? -EIO : 0;
}

static int write_ram(uint8_t ram, const uint8_t *frame)
{
	int err = CMD(0x4E, 0x00);

	err = err ? err : CMD(0x4F, 0x00, 0x00);
	err = err ? err : cmd(ram, frame, EPD_BYTES);
	return err ? -EIO : 0;
}

/* Load the waveform, set the discharge option, drive the panel. Returns busy ms or an error. */
static int activate(uint8_t load_seq, uint8_t drive_seq, int timeout_ms)
{
	int rise_ms = 0, busy;
	int err = CMD(0x22, load_seq);

	err = err ? err : cmd0(0x20);
	k_msleep(2);
	if (err || wait_idle(2000) < 0) {
		return err ? -EIO : -ETIMEDOUT;
	}
	err = CMD(0x3F, 0x22);                          /* after the load: the load would overwrite it */
	err = err ? err : CMD(0x22, drive_seq);
	err = err ? err : cmd0(0x20);
	if (err) {
		return -EIO;
	}
	while (gpio_pin_get_dt(&board_epd_busy) == 0) { /* a panel that is there raises BUSY at once */
		if (++rise_ms > 300) {
			return -ENODEV;
		}
		k_busy_wait(1000);
	}
	busy = wait_idle(timeout_ms);
	return busy < 0 ? busy : busy + rise_ms;
}

/* One-command update: the controller loads the waveform and drives the panel in one go */
static int activate_once(uint8_t seq, int timeout_ms)
{
	int rise_ms = 0, busy;
	int err = CMD(0x22, seq);

	err = err ? err : cmd0(0x20);
	if (err) {
		return -EIO;
	}
	while (gpio_pin_get_dt(&board_epd_busy) == 0) {
		if (++rise_ms > 300) {
			return -ENODEV;
		}
		k_busy_wait(1000);
	}
	busy = wait_idle(timeout_ms);
	return busy < 0 ? busy : busy + rise_ms;
}

/* Waveform register 0x32 with every phase length zero: nothing is driven. Byte 224 is the frame
 * rate (SSD1683 table 6-7: 1 = 25 Hz, 2 = 50 Hz ... 5 = 125 Hz). The two discharge scans and the
 * controller's five-frame supply shutdown both run at that rate. Measured for the whole discharge
 * cycle: 566 ms with 0, 378 ms at 25 Hz, 237 ms at 50 Hz, 152 ms at 125 Hz.
 *
 * Battery results on the first board (2026-12-11), supply cut after every update:
 *   rate 0, 100 ms settle, 500 ms pause: clean.
 *   rate 2 (50 Hz), 10 ms settle: the panel grays while powered down.
 *   rate 2 (50 Hz), 100 ms settle: still grays. (Clean while the supply stays on.)
 * So the slow shutdown is what keeps the image clean through the power cut. 25 Hz is untested.
 */
#define DISCHARGE_FRAME_RATE 0x00

static int partial_mode = EPD_PARTIAL_STOCK_THEN_DISCHARGE;
static int partial_hold_ms = 500;
static int discharge_frame_rate = DISCHARGE_FRAME_RATE;
static int settle_ms = 100;

void epd_partial_config(int mode, int hold_ms, int frame_rate, int settle)
{
	partial_mode = mode;
	partial_hold_ms = hold_ms;
	discharge_frame_rate = frame_rate;
	settle_ms = settle;
}

static int load_empty_lut(uint8_t frame_rate)
{
	static uint8_t lut[227];

	lut[224] = frame_rate;
	return cmd(0x32, lut, sizeof(lut));
}

/* Discharge the pixels and the high-voltage rails without driving the image: an empty waveform,
 * end option 0x22, one display cycle. For use before the supply is cut.
 */
static int discharge_only(void)
{
	int err = load_empty_lut((uint8_t)discharge_frame_rate);

	err = err ? err : CMD(0x3F, 0x22);
	err = err ? err : CMD(0x22, 0xC7);
	err = err ? err : cmd0(0x20);
	k_msleep(2);
	return err ? -EIO : wait_idle(2000);
}


int epd_show(const uint8_t *before, const uint8_t *now, int full)
{
	int busy;
	int err = init();

	/* RAM 0x26 = what the panel shows now, RAM 0x24 = what it should show */
	err = err ? err : write_ram(0x26, full ? now : before);
	err = err ? err : write_ram(0x24, now);
	if (err) {
		return err;
	}
	if (full) {
		/* accelerated full refresh: temperature register forced, waveform mode 1 */
		err = CMD(0x21, 0x40, 0x00);
		err = err ? err : CMD(0x1A, 0x6E);
		busy = err ? -EIO : activate(0x91, 0xC7, 5000);
	} else {
		/* differential refresh: sensed temperature, black / white waveform (R RAM = old image).
		 * The end option is NOT overridden right after this short waveform: forcing the discharge
		 * scans there (as the full refresh does) left the black-to-white pixels gray.
		 */
		err = CMD(0x21, 0x00, 0x00);
		if (err) {
			busy = -EIO;
		} else if (partial_mode == EPD_PARTIAL_DISCHARGE_AT_END) {
			busy = activate(0xB9, 0xCF, 3000);
		} else if (partial_mode == EPD_PARTIAL_SPLIT_NO_EOPT) {
			err = CMD(0x22, 0xB9);
			err = err ? err : cmd0(0x20);
			k_msleep(2);
			busy = (err || wait_idle(2000) < 0) ? -EIO : activate_once(0xCF, 3000);
		} else {
			busy = activate_once(0xFF, 3000);
			if (busy >= 0 && (partial_mode == EPD_PARTIAL_STOCK_THEN_DISCHARGE ||
					  partial_mode == EPD_PARTIAL_STOCK_THEN_NULL_UPDATE)) {
				int extra;

				/* The stock sequence ends with the pixel voltage kept and VCOM / VGL floating;
				 * cutting the supply in that state grays the image. Let the pixels finish
				 * moving, then discharge pixels and rails in order.
				 */
				k_msleep(partial_hold_ms);
				if (partial_mode == EPD_PARTIAL_STOCK_THEN_DISCHARGE) {
					extra = discharge_only();
				} else {
					extra = write_ram(0x26, now);   /* old = new: nothing to drive */
					extra = extra ? extra : activate(0xB9, 0xCF, 3000);
				}
				busy = extra < 0 ? extra : busy + partial_hold_ms + extra;
			}
		}
	}
	if (busy >= 0) {
		CMD(0x10, 0x01);                        /* deep sleep; BUSY stays high from here on */
		/* 100 ms as in LowPowerTemp-main; shorter is untested with the slow discharge */
		k_msleep(settle_ms);
	}
	return busy;
}

int epd_show_fast(const uint8_t *before, const uint8_t *now)
{
	int err = init();

	err = err ? err : write_ram(0x26, before);
	err = err ? err : write_ram(0x24, now);
	err = err ? err : (CMD(0x21, 0x00, 0x00) ? -EIO : 0);
	if (err) {
		return err;
	}
	int busy = activate_once(0xFF, 3000);

	if (busy >= 0) {
		CMD(0x10, 0x01);                        /* deep sleep until the next update's reset */
	}
	return busy;
}

/* ---------------------------------------------------------------- bench access */

int epd_bench_init(void)
{
	return init();
}

int epd_bench_cmd(uint8_t command, const uint8_t *data, size_t len)
{
	return cmd(command, data, len);
}

int epd_bench_empty_lut(uint8_t frame_rate)
{
	return load_empty_lut(frame_rate);
}

int epd_bench_go(int timeout_ms)
{
	int64_t t0 = k_uptime_get();

	if (cmd0(0x20)) {
		return -EIO;
	}
	while (gpio_pin_get_dt(&board_epd_busy) == 0) {         /* BUSY may take a moment to rise */
		if (k_uptime_get() - t0 > 20) {
			return 0;
		}
		k_busy_wait(200);
	}
	return wait_idle(timeout_ms) < 0 ? -ETIMEDOUT : (int)(k_uptime_get() - t0);
}

int epd_bench_frames(const uint8_t *old_frame, const uint8_t *new_frame)
{
	int err = write_ram(0x26, old_frame);

	return err ? err : write_ram(0x24, new_frame);
}
