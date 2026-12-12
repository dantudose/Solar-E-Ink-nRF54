/* GDEY042T81 / Waveshare 4.2" V2 (SSD1683), 400 x 300, black / white, on a rail that is cut after every update */
#ifndef EPD_H
#define EPD_H

#include <stddef.h>
#include <stdint.h>

#define EPD_W      400
#define EPD_H_PX   300
#define EPD_BYTES  (EPD_W / 8 * EPD_H_PX)       /* 15000: 1 = white, 0 = black, bit 7 = leftmost pixel */

/* Show `now`. Partial: only the pixels that differ from `before` are driven (no flash); the
 * controller has lost its memory with the power, so `before` (what the panel shows) is loaded first.
 * Full: complete refresh (flashes), `before` is ignored.
 * Returns the time the panel was busy in ms, -ENODEV (no panel answered), -ETIMEDOUT or -EIO.
 * The panel is left in deep sleep, ready for the power to be cut.
 */
int epd_show(const uint8_t *before, const uint8_t *now, int full);

/* A differential update for screens that change while the panel stays powered (the button menus):
 * the panel's own partial update and nothing after it, about 0.5 s. The image must not be left like
 * this when the power is cut: the last update before that has to be an epd_show().
 */
int epd_show_fast(const uint8_t *before, const uint8_t *now);

/* How a partial refresh ends (for tuning on the bench; see epd.c). Default EPD_PARTIAL_STOCK. */
enum {
	/* load, end option 0x22, drive. Leaves gray ghosts: the discharge scans come too early. */
	EPD_PARTIAL_DISCHARGE_AT_END = 0,
	/* the panel's own sequence (0x22 0xFF), nothing added. Clean while powered, but the image
	 * turns gray when the supply is then cut (seen on battery, 2026-12-11).
	 */
	EPD_PARTIAL_STOCK = 1,
	/* stock, a pause for the pixels to settle, then a discharge cycle with an empty waveform */
	EPD_PARTIAL_STOCK_THEN_DISCHARGE = 2,
	/* load, drive, end option left as loaded */
	EPD_PARTIAL_SPLIT_NO_EOPT = 3,
	/* stock, a pause, then a discharge cycle that runs the panel's own waveform with old = new */
	EPD_PARTIAL_STOCK_THEN_NULL_UPDATE = 4,
};
/* mode: above. hold_ms: pause before the discharge cycle. frame_rate: its scan rate (waveform
 * byte 224: 0 = slowest, 2 = 50 Hz, 5 = 125 Hz). settle_ms: wait after deep sleep, before the
 * supply may be cut.
 */
void epd_partial_config(int mode, int hold_ms, int frame_rate, int settle_ms);

/* Bench access from the USB console: raw controller commands and BUSY timing */
int epd_bench_init(void);
int epd_bench_cmd(uint8_t command, const uint8_t *data, size_t len);
int epd_bench_empty_lut(uint8_t frame_rate);
int epd_bench_go(int timeout_ms);       /* command 0x20; returns how long BUSY stayed high, in ms */
int epd_bench_frames(const uint8_t *old_frame, const uint8_t *new_frame);

#endif
