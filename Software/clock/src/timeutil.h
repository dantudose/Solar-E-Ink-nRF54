/* Calendar arithmetic without libc: UTC seconds <-> date, EU summer time, Romanian date text */
#ifndef TIMEUTIL_H
#define TIMEUTIL_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

struct civil {
	int year;       /* e.g. 2026 */
	int mon;        /* 1..12 */
	int day;        /* 1..31 */
	int hour, min, sec;
	int wday;       /* 0 = Sunday */
	bool dst;       /* set by local_from_utc() */
};

void civil_from_unix(uint32_t t, struct civil *c);
uint32_t unix_from_civil(int year, int mon, int day, int hour, int min, int sec);

/* Local time in a zone that follows EU summer time; std_offset_h is the winter offset from UTC */
void local_from_utc(uint32_t t, int std_offset_h, struct civil *local);

/* "Sâmbătă, 14 Noi", already in the date font's character codes (0x7F â, 0x80 ț, 0x81 ă) */
void romanian_date(const struct civil *c, char *text, size_t size);
const char *romanian_month(int mon);            /* "Ian" .. "Dec" for 1..12 */
int days_in_month(int year, int mon);

#endif
