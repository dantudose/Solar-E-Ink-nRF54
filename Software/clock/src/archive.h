/* The hourly archive: years of readings in the nRF54L15's RRAM, one record per hour, averaged from the
 * five-minute history in the FRAM (history.h) as each hour ends. It lives in the spare firmware slot,
 * which the USB updates never use (they install into the firmware's own slot), in a ring that overwrites
 * its oldest hour once it is full: 42,495 hours, 4.8 years.
 *
 * The graphs over 30 days and a year draw it. This header is also built on the computer (the screen
 * previews), so it has no Zephyr in it.
 */
#ifndef ARCHIVE_H
#define ARCHIVE_H

#include <stdbool.h>
#include <stdint.h>
#include "history.h"

#define ARCHIVE_HOUR_S 3600U

/* One hour: the average of its five-minute readings, and for temperature and humidity also their
 * lowest and highest. A reading the hour has none of is HISTORY_NO_TEMP, _NO_RH or _NO_MV.
 */
struct archive_hour {
	uint32_t t;                     /* UTC, the start of the hour */
	int16_t temp_c10, temp_min_c10, temp_max_c10;   /* tenths of a degree */
	int16_t rh_c10, rh_min_c10, rh_max_c10;         /* tenths of a percent, in half percent steps */
	int16_t mv;                     /* battery, in 10 mV steps */
	uint8_t flags;                  /* HISTORY_F_... of any reading in the hour */
	uint8_t readings;               /* how many five-minute readings it was made from */
};

/* The hour of e[0..n) (one hour's five-minute entries), summed up */
void archive_summarise(const struct history_entry *e, int n, struct archive_hour *out);

/* From the five-minute entries e[0..n) (oldest first): store every hour that is over by `now` and later
 * than the newest hour stored. Entries made up for the bench (HISTORY_F_DEMO) are left out. Returns how
 * many hours were stored, or an error.
 */
int archive_update(const struct history_entry *e, int n, uint32_t now);

/* Store one hour, if it is later than the newest. Returns 1 if stored, 0 if not, or an error. */
int archive_add(const struct archive_hour *h);

/* How many hours it holds; the i-th oldest (false if that record is damaged); the first at or after t */
int archive_count(void);
bool archive_get(int i, struct archive_hour *out);
int archive_find(uint32_t t);

/* UTC of the newest hour stored, 0 if none */
uint32_t archive_newest(void);

/* Forget the hours from t on: the clock was set back */
int archive_cut(uint32_t t);

int archive_clear(void);

#endif
