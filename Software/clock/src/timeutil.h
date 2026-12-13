/* Calendar arithmetic without libc: UTC seconds <-> date, EU summer time, date text in Romanian and English */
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

/* Summer-time rules. DST_EU is 0 so that settings stored before the rules existed keep the EU rule. */
enum { DST_EU, DST_NONE, DST_US, DST_COUNT };

/* Local time: std_offset_h is the zone's standard (winter) offset from UTC, dst_rule one of DST_... */
void local_from_utc(uint32_t t, int std_offset_h, int dst_rule, struct civil *local);

/* The languages of the screens */
enum { LANG_RO, LANG_EN, LANG_COUNT };

/* "Sâmbătă, 14 Noi" or "Saturday 14 Nov", already in the fonts' character codes (0x7F â, 0x80 ț,
 * 0x81 ă). short_day: the weekday in three letters. wday 0 = Sunday, mon 1..12.
 */
void date_text(int wday, int day, int mon, int lang, bool short_day, char *text, size_t size);
const char *month_name(int mon, int lang);      /* "Ian" .. "Dec" or "Jan" .. "Dec" for 1..12 */
const char *weekday_name(int wday, int lang, bool short_day);  /* "Luni" / "Lun", "Monday" / "Mon"; 0 = Sunday */
int days_in_month(int year, int mon);

#endif
