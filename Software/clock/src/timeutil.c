/* EU summer-time rule and Romanian date wording ported from LowPowerTemp-main (EuropeanTime.h, RomanianDate.h);
 * the English wording is this firmware's own.
 */
#include "timeutil.h"

#include <stdio.h>

static int32_t days_from_civil(int y, int m, int d)
{
	y -= m <= 2;
	int era = (y >= 0 ? y : y - 399) / 400;
	int yoe = y - era * 400;
	int doy = (153 * (m + (m > 2 ? -3 : 9)) + 2) / 5 + d - 1;
	int doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;

	return era * 146097 + doe - 719468;
}

void civil_from_unix(uint32_t t, struct civil *c)
{
	int32_t days = (int32_t)(t / 86400U);
	uint32_t rem = t % 86400U;
	int32_t z = days + 719468;
	int era = (z >= 0 ? z : z - 146096) / 146097;
	int doe = z - era * 146097;
	int yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
	int doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
	int mp = (5 * doy + 2) / 153;

	c->day = doy - (153 * mp + 2) / 5 + 1;
	c->mon = mp < 10 ? mp + 3 : mp - 9;
	c->year = yoe + era * 400 + (c->mon <= 2);
	c->hour = rem / 3600;
	c->min = (rem % 3600) / 60;
	c->sec = rem % 60;
	c->wday = (days + 4) % 7;               /* 1970-01-01 was a Thursday */
	c->dst = false;
}

uint32_t unix_from_civil(int year, int mon, int day, int hour, int min, int sec)
{
	return (uint32_t)days_from_civil(year, mon, day) * 86400U + hour * 3600 + min * 60 + sec;
}

/* EU summer time runs from 01:00 UTC on the last Sunday in March to 01:00 UTC on the last Sunday in October */
static bool eu_dst(const struct civil *utc)
{
	if (utc->mon < 3 || utc->mon > 10) {
		return false;
	}
	if (utc->mon > 3 && utc->mon < 10) {
		return true;
	}
	int last_sunday = 31 - ((utc->wday + 31 - utc->day) % 7);       /* both months have 31 days */
	bool at_or_after = utc->day > last_sunday || (utc->day == last_sunday && utc->hour >= 1);

	return utc->mon == 3 ? at_or_after : !at_or_after;
}

static int weekday(int year, int mon, int day)         /* 0 = Sunday */
{
	return ((days_from_civil(year, mon, day) + 4) % 7 + 7) % 7;
}

/* US summer time runs from 02:00 local standard time on the second Sunday in March to 02:00 local
 * summer time (01:00 standard time) on the first Sunday in November. local_std: local standard time.
 */
static bool us_dst(uint32_t local_std)
{
	struct civil c;

	civil_from_unix(local_std, &c);
	int first_sunday_mar = 1 + (7 - weekday(c.year, 3, 1)) % 7;
	int first_sunday_nov = 1 + (7 - weekday(c.year, 11, 1)) % 7;

	return local_std >= unix_from_civil(c.year, 3, first_sunday_mar + 7, 2, 0, 0) &&
	       local_std < unix_from_civil(c.year, 11, first_sunday_nov, 1, 0, 0);
}

void local_from_utc(uint32_t t, int std_offset_h, int dst_rule, struct civil *local)
{
	uint32_t local_std = t + std_offset_h * 3600;
	bool dst = false;

	if (dst_rule == DST_EU) {
		struct civil utc;

		civil_from_unix(t, &utc);
		dst = eu_dst(&utc);
	} else if (dst_rule == DST_US) {
		dst = us_dst(local_std);
	}
	civil_from_unix(local_std + (dst ? 3600 : 0), local);
	local->dst = dst;
}

static const char *const months[LANG_COUNT][12] = {
	{ "Ian", "Feb", "Mar", "Apr", "Mai", "Iun", "Iul", "Aug", "Sep", "Oct", "Noi", "Dec" },
	{ "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" },
};

const char *month_name(int mon, int lang)
{
	return months[lang == LANG_EN ? LANG_EN : LANG_RO][(mon + 11) % 12];
}

int days_in_month(int year, int mon)
{
	static const uint8_t days[] = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };

	if (mon == 2 && year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)) {
		return 29;
	}
	return days[(mon + 11) % 12];
}

const char *weekday_name(int wday, int lang, bool short_day)
{
	static const char *const weekdays[LANG_COUNT][2][7] = {
		{ { "Duminic\x81", "Luni", "Mar\x80i", "Miercuri", "Joi", "Vineri", "S\x7Fmb\x81t\x81" },
		  { "Dum", "Lun", "Mar", "Mie", "Joi", "Vin", "S\x7Fm" } },
		{ { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" },
		  { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" } },
	};

	return weekdays[lang == LANG_EN ? LANG_EN : LANG_RO][short_day ? 1 : 0][((wday % 7) + 7) % 7];
}

void date_text(int wday, int day, int mon, int lang, bool short_day, char *text, size_t size)
{
	/* Romanian has a comma after the weekday, English has none: "Duminic\x81, 13 Dec", "Sunday 13 Dec" */
	snprintf(text, size, lang == LANG_EN ? "%s %02d %s" : "%s, %02d %s", weekday_name(wday, lang, short_day),
		 day, month_name(mon, lang));
}
