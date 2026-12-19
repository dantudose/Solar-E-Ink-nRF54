/* What survives the power cut between wakes, kept in the FRAM:
 * the frame the panel is showing (so the next update can be differential) and a small record.
 */
#ifndef STATE_H
#define STATE_H

#include <stdbool.h>
#include <stdint.h>
#include <zephyr/toolchain.h>
#include "fram_map.h"

#define STATE_FRAME_AT  FRAM_FRAME_AT   /* 15000 bytes */
#define STATE_AT        FRAM_STATE_AT   /* the record below */

#define STATE_F_VALID   0x01            /* the stored frame is what the panel shows */
#define STATE_F_PENDING 0x02            /* a display update was started and not confirmed */

struct ui_state {
	uint8_t magic[4];               /* "SEU7" */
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
	uint8_t lang;                   /* LANG_RO or LANG_EN (timeutil.h). New in "SEU3" */
	uint8_t dst_rule;               /* DST_EU, DST_NONE or DST_US (timeutil.h). New in "SEU4", as is: */
	uint8_t setup_boots;            /* wakes left that start phone setup by themselves while the clock is not set */
	uint8_t ship;                   /* SHIP_... New in "SEU5", as are the fields after it */
	uint8_t ship_synced;            /* ship_last is the start of a wake the wake timer counts its minute from */
	uint8_t time_unset;             /* the time was cleared for shipping: not trusted until it is set again */
	uint8_t ship_last_centi;
	uint32_t ship_last;             /* RTC time (s, and 1/100 s above) at the start of the last wake in ship mode */
	uint32_t n_ship_wakes;          /* wakes in ship mode that switched off again at once */
	uint8_t bthome;                 /* 1: the readings are broadcast for Home Assistant. New in "SEU6"; 0 = off */
	uint8_t clock12;                /* 1: 12-hour time with am / pm. New in "SEU7"; 0 = 24 hours */
	uint16_t crc16;                 /* always last: older records are this record cut short, then their checksum */
} __packed;

/* Ship mode: the board switches itself off again at every wake of the wake timer */
enum { SHIP_OFF, SHIP_OWNER, SHIP_FACTORY };    /* OWNER: switched off from the menu; FACTORY: as new */

/* Wakes that start phone setup by themselves on a board that has never been set up */
#define STATE_SETUP_BOOTS_NEW 10

bool state_load(struct ui_state *s);    /* false: nothing valid stored, *s holds defaults */
int state_save(struct ui_state *s);
int state_frame_load(uint8_t *frame);
/* Writes only the rows that differ from `previous` (NULL: the whole frame) */
int state_frame_save(const uint8_t *frame, const uint8_t *previous);
uint32_t state_frame_crc(const uint8_t *frame);

#endif
