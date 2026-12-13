#include "history_demo.h"
#include "timeutil.h"

/* cos(2 pi (h - 15) / 24) x 1000 for h = 0..24: warmest at 15:00 */
static const int16_t day_wave[25] = {
	-707, -866, -966, -1000, -966, -866, -707, -500, -259, 0, 259, 500, 707,
	866, 966, 1000, 966, 866, 707, 500, 259, 0, -259, -500, -707,
};

static int wave(const struct civil *lt)
{
	int a = day_wave[lt->hour], b = day_wave[lt->hour + 1];

	return a + (b - a) * lt->min / 60;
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
			.flags = usb ? HISTORY_F_USB : 0,
		};
	}
	return n;
}
