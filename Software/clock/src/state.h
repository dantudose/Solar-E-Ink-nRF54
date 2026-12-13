/* What survives the power cut between wakes, kept in the FRAM:
 * the frame the panel is showing (so the next update can be differential) and a small record.
 */
#ifndef STATE_H
#define STATE_H

#include <stdbool.h>
#include <stdint.h>
#include <zephyr/toolchain.h>

#define STATE_FRAME_AT  0x0000U         /* 15000 bytes */
#define STATE_AT        0x3B00U         /* the record below; 0x6000 and up belongs to the bring-up test */

#define STATE_F_VALID   0x01            /* the stored frame is what the panel shows */
#define STATE_F_PENDING 0x02            /* a display update was started and not confirmed */

struct ui_state {
	uint8_t magic[4];               /* "SEU3" */
	uint8_t flags;
	int8_t tz_std_hours;            /* winter offset from UTC */
	uint8_t partial_mode;           /* EPD_PARTIAL_...: how a partial refresh ends */
	uint8_t partial_hold_20ms;      /* pause before the discharge cycle, in 20 ms steps */
	uint8_t discharge_frame_rate;   /* waveform byte 224 for the discharge cycle */
	uint8_t settle_10ms;            /* wait after deep sleep before power-down, in 10 ms steps */
	uint8_t low_battery;            /* the "battery empty" screen is up and the minute updates are stopped */
	uint16_t partial_count;         /* differential refreshes since the last full one */
	uint32_t frame_crc;
	uint32_t build_time;            /* firmware that last ran (BUILD_UNIX_TIME) */
	uint32_t wakes;                 /* statistics from here on */
	uint32_t n_full, n_partial, n_skipped;
	uint32_t n_alarm_wakes;         /* battery wakes that found the RTC alarm flag set */
	uint32_t n_waited;              /* wakes that came just before a minute and waited for it */
	uint8_t last_wake_second;       /* RTC seconds when the last battery wake started */
	uint16_t last_awake_ms;         /* application run time of the last battery wake */
	uint16_t last_busy_ms;          /* panel busy time of the last refresh */
	uint16_t range_day;             /* local day (days since 1970) of the ranges below; 0 = none yet */
	int16_t temp_min_c10, temp_max_c10;     /* that day's lowest and highest temperature, tenths of a degree */
	uint8_t rh_min, rh_max;         /* and humidity, percent */
	uint8_t lang;                   /* LANG_RO or LANG_EN (timeutil.h). New in "SEU3"; everything above is as in "SEU2" */
	uint16_t crc16;
} __packed;

bool state_load(struct ui_state *s);    /* false: nothing valid stored, *s holds defaults */
int state_save(struct ui_state *s);
int state_frame_load(uint8_t *frame);
/* Writes only the rows that differ from `previous` (NULL: the whole frame) */
int state_frame_save(const uint8_t *frame, const uint8_t *previous);
uint32_t state_frame_crc(const uint8_t *frame);

#endif
