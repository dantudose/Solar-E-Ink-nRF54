/* The readings of the last week, kept in the FRAM: one entry every five minutes, in a ring that
 * overwrites the oldest entry once it is full. Each entry has its time, so a gap (the clock off, the
 * battery empty) stays a gap.
 */
#ifndef HISTORY_H
#define HISTORY_H

#include <stdbool.h>
#include <stdint.h>

#define HISTORY_INTERVAL_S 300U
#define HISTORY_CAPACITY   2048         /* 7 days and 2.7 hours */

#define HISTORY_NO_TEMP    INT16_MIN
#define HISTORY_NO_RH      (-1)
#define HISTORY_NO_MV      0

#define HISTORY_F_USB      0x01         /* USB power was present */
#define HISTORY_F_STOPPED  0x02         /* the battery was empty: the clock showed no time */
#define HISTORY_F_DEMO     0x04         /* made up for the bench (console Hdemo): never archived */

struct history_entry {
	uint32_t t;             /* UTC, the start of its five minutes */
	int16_t temp_c10;       /* tenths of a degree (stored as such), or HISTORY_NO_TEMP */
	int16_t rh_c10;         /* tenths of a percent (stored in half percent steps), or HISTORY_NO_RH */
	int16_t mv;             /* battery (stored in 10 mV steps, 2.50 to 5.04 V), or HISTORY_NO_MV */
	uint8_t flags;          /* HISTORY_F_... */
};

/* Store e if its five minutes are later than those of the newest entry.
 * Returns 1 if stored, 0 if not due yet, or an error.
 */
int history_add(const struct history_entry *e);

/* No entry yet for the five minutes that utc falls in */
bool history_due(uint32_t utc);

/* UTC of the newest entry, 0 if none */
uint32_t history_newest(void);

/* Every entry, oldest first, at most max. Returns how many, or an error. */
int history_read(struct history_entry *out, int max);

/* The clock was corrected by delta_s seconds: every entry moves with it, so that it keeps the time it
 * had on the clock face. A correction of less than two and a half minutes changes nothing.
 */
int history_shift(int32_t delta_s);

int history_clear(void);

#endif
