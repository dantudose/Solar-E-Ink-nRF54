#include "history_demo.h"
#include <zephyr/sys/util.h>
#include "timeutil.h"

/* cos(2 pi (h - 15) / 24) x 1000 for h = 0..24: warmest at 15:00 */
static const int16_t day_wave[25] = {
	-707, -866, -966, -1000, -966, -866, -707, -500, -259, 0, 259, 500, 707,
	866, 966, 1000, 966, 866, 707, 500, 259, 0, -259, -500, -707,
};

/* day_wave at x minutes of its 24 "hours" (0 to 1439) */
static int cos24(int x)
{
	int a = day_wave[x / 60], b = day_wave[x / 60 + 1];

	return a + (b - a) * (x % 60) / 60;
}

static int wave(const struct civil *lt)
{
	return cos24(lt->hour * 60 + lt->min);
}

static int noise(uint32_t t, int range)         /* the same for the same t: -range..range */
{
	uint32_t x = (t / HISTORY_INTERVAL_S) * 2654435761U;

	return (int)((x >> 16) % (uint32_t)(2 * range + 1)) - range;
}

/* Eight made-up days, one after the other by local date: each warmer or cooler (in steps of 0.3
 * degrees, blended into the next day over its 24 hours) and more or less sunny (in tenths)
 */
static const int8_t day_temp[8] = { 4, -6, 1, 9, -3, 6, -1, 2 };
static const uint8_t day_sun[8] = { 9, 3, 6, 10, 2, 8, 5, 7 };

int history_demo(uint32_t end, int tz_std_hours, int dst_rule, struct history_entry *out, int max)
{
	uint32_t last = end / HISTORY_INTERVAL_S * HISTORY_INTERVAL_S;
	uint32_t first = last - (uint32_t)(max - 1) * HISTORY_INTERVAL_S;
	int32_t mv = 3880;
	int n = 0;

	for (uint32_t t = first; t <= last && n < max; t += HISTORY_INTERVAL_S) {
		struct civil lt;

		local_from_utc(t, tz_std_hours, dst_rule, &lt);
		int day = (int)(unix_from_civil(lt.year, lt.mon, lt.day, 0, 0, 0) / 86400U % 8U);
		int minute = lt.hour * 60 + lt.min;
		int shift = 3 * (day_temp[day] + (day_temp[(day + 1) % 8] - day_temp[day]) * minute / 1440);
		int w = wave(&lt);
		bool usb = day == 2 && lt.hour >= 9 && lt.hour < 13;

		/* the solar cell: from 7 to 17, more around midday and on sunny days; at night a slow fall */
		if (usb) {
			mv = mv < 4150 ? mv + 15 : 4150;
		} else if (lt.hour >= 7 && lt.hour < 17) {
			mv += (w + 500) * day_sun[day] / 3000;
		} else {
			mv -= 1;
		}
		mv = mv > 4180 ? 4180 : mv < 3400 ? 3400 : mv;
		if (day == 4 && lt.hour >= 1 && lt.hour < 4) {
			continue;               /* switched off for three hours: a gap */
		}
		out[n++] = (struct history_entry){
			.t = t,
			.temp_c10 = (int16_t)(215 + 25 * w / 1000 + shift + noise(t, 1)),
			.rh_c10 = (int16_t)(470 - 90 * w / 1000 - shift * 4 / 3 + noise(t + 7, 4)),
			.mv = (int16_t)(mv + (usb ? noise(t, 40) : noise(t, 3))),
			.flags = (usb ? HISTORY_F_USB : 0) | HISTORY_F_DEMO,
		};
	}
	return n;
}

static int hash(uint32_t x, int range)          /* the same for the same x: 0..range-1 */
{
	return (int)((x * 2654435761U) >> 16) % range;
}

/* Warmer and more humid in summer (warmest around 19 July), a cool and a warm spell now and then, more
 * sun for the battery in summer, USB power on a day now and then, and on others the clock off at night
 */
bool archive_demo(uint32_t end, int i, int n, int tz_std_hours, int dst_rule, struct archive_hour *out)
{
	uint32_t t = end - (uint32_t)(n - i) * 3600U;
	struct civil lt;

	local_from_utc(t, tz_std_hours, dst_rule, &lt);
	uint32_t day = (uint32_t)(unix_from_civil(lt.year, lt.mon, lt.day, 0, 0, 0) / 86400U);
	int doy = (int)(day - unix_from_civil(lt.year, 1, 1, 0, 0, 0) / 86400U);
	int season = cos24((doy * 1440 / 365 + 111) % 1440);
	int w = wave(&lt), spell = hash(day / 4, 31) - 15;
	bool usb = hash(day, 29) == 0 && lt.hour >= 10 && lt.hour < 14;
	int temp = 215 + 30 * season / 1000 + 20 * w / 1000 + spell;
	int rh = CLAMP(450 + 100 * season / 1000 - 60 * w / 1000 - 2 * spell + hash(t, 21) - 10, 150, 900);
	int mv = 3800 + 180 * season / 1000 + (lt.hour >= 8 && lt.hour < 18 ? 30 + 60 * w / 1000 : -20) + 3 * spell;

	if (hash(day, 53) == 7 && lt.hour < 6) {
		return false;                   /* off for the night */
	}
	*out = (struct archive_hour){
		.t = t,
		.temp_c10 = (int16_t)temp,
		.temp_min_c10 = (int16_t)(temp - 3 - hash(t, 7)),
		.temp_max_c10 = (int16_t)(temp + 3 + hash(t + 1, 7)),
		.rh_c10 = (int16_t)(rh / 5 * 5),
		.rh_min_c10 = (int16_t)((rh - 5 - hash(t + 2, 15)) / 5 * 5),
		.rh_max_c10 = (int16_t)((rh + 5 + hash(t + 3, 15)) / 5 * 5),
		.mv = (int16_t)(usb ? 4120 : CLAMP(mv, 3450, 4100) / 10 * 10),
		.flags = usb ? HISTORY_F_USB : 0,
		.readings = 12,
	};
	return true;
}
