/* The hourly archive (archive.h) in the RRAM.
 *
 * Where: the spare firmware slot (mcuboot_secondary, 680 KB at 0xBA000), less its first 4 KB, where
 * MCUboot looks for an image header, and its last 12 KB, where it looks for an update's trailer. Those
 * stay as they are, so MCUboot never takes the archive for an update waiting to be installed.
 *
 * How: in 16-byte lines, the RRAM's unit of writing. A header line, then one hour per line in a ring.
 * A blank line is all ones (the RRAM has no erase: blank is written like anything else). Nothing about
 * the ring is kept anywhere else: the first time a wake needs the archive, it reads the hour of every
 * line and takes the latest as the newest and the earliest as the oldest. Only those two are checked;
 * if one of them is damaged (a power cut while it was being written), every line is, and the damaged
 * ones are blanked. A damaged record elsewhere fails its check when it is read and is passed over.
 *
 * Each line is written once per pass of the ring, once in 4.8 years; the RRAM is good for about
 * 10,000 writes of a line.
 */
#include <stddef.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/flash.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/crc.h>
#include <zephyr/sys/util.h>
#include <pm_config.h>

#include "archive.h"

#define LINE     16U
#define AREA_AT  (PM_MCUBOOT_SECONDARY_ADDRESS + 0x1000U)
#define AREA_END (PM_MCUBOOT_SECONDARY_ADDRESS + PM_MCUBOOT_SECONDARY_SIZE - 0x3000U)
#define LINES    ((AREA_END - AREA_AT) / LINE - 1U)     /* hours: the lines after the header */
#define NO_HALF  0xFFU                                  /* rh_half, mv_10: no reading */

/* An hour as stored: one line */
struct stored {
	uint8_t hour[3];        /* UTC / 3600 */
	uint8_t temp[3][2];     /* average, lowest, highest: tenths of a degree, signed; INT16_MIN: none */
	uint8_t rh_half[3];     /* average, lowest, highest: half percent steps, 0 to 200 */
	uint8_t mv_10;          /* (mV - 2500) / 10 */
	uint8_t flags;          /* HISTORY_F_USB, HISTORY_F_STOPPED */
	uint8_t readings;
	uint8_t check;          /* CRC-8 of the bytes before it */
} __packed;

struct header {
	uint8_t magic[4];       /* "ARH1" */
	uint32_t lines;         /* the layout it was written with: another one starts afresh */
	uint8_t line_size;
	uint8_t reserved[5];
	uint16_t crc;           /* CRC-16 of the bytes before it */
} __packed;

BUILD_ASSERT(sizeof(struct stored) == LINE && sizeof(struct header) == LINE, "a record is one RRAM line");
BUILD_ASSERT(AREA_AT % 0x1000U == 0 && AREA_END % 0x1000U == 0 && AREA_END > AREA_AT, "the archive's place");

static const struct device *const rram = DEVICE_DT_GET(DT_CHOSEN(zephyr_flash_controller));
static const uint8_t ones[LINE] = { [0 ... LINE - 1] = 0xFF };

static bool scanned;            /* the ring is known: */
static int32_t newest = -1;     /*   where the newest hour is (-1: none), */
static uint32_t oldest;         /*   the oldest, */
static uint32_t newest_hour;    /*   and the newest's UTC / 3600 */

/* Line 0 is the header, the hours' ring starts at line 1 */
static const uint8_t *line_at(uint32_t line)
{
	return (const uint8_t *)(DT_REG_ADDR(DT_CHOSEN(zephyr_flash)) + AREA_AT + line * LINE);
}

static const struct stored *rec(uint32_t r)
{
	return (const struct stored *)line_at(r + 1);
}

static int line_write(uint32_t line, const void *data)
{
	return flash_write(rram, AREA_AT + line * LINE, data, LINE);
}

static bool blank(const uint8_t *p)
{
	return memcmp(p, ones, LINE) == 0;
}

static uint32_t hour_of(const struct stored *s)
{
	return s->hour[0] | (uint32_t)s->hour[1] << 8 | (uint32_t)s->hour[2] << 16;
}

static bool good(const struct stored *s)
{
	uint32_t h = hour_of(s);

	return h != 0 && h != 0xFFFFFFU && s->readings != 0 &&
	       s->check == crc8_ccitt(0xFF, s, offsetof(struct stored, check));
}

static uint16_t header_crc(const struct header *x)
{
	return crc16_itu_t(0xFFFF, (const uint8_t *)x, offsetof(struct header, crc));
}

/* Blank every line that is not, then write the header */
static int format(void)
{
	struct header x = { .magic = "ARH1", .lines = LINES, .line_size = LINE };
	int err = 0;

	for (uint32_t line = 1; line <= LINES && !err; line++) {
		if (!blank(line_at(line))) {
			err = line_write(line, ones);
		}
	}
	x.crc = header_crc(&x);
	return err ? err : line_write(0, &x);
}

/* The newest and the oldest hour; with `check` only among records that pass their check */
static void find_ends(bool check)
{
	uint32_t earliest = UINT32_MAX;

	newest = -1;
	newest_hour = 0;
	oldest = 0;
	for (uint32_t r = 0; r < LINES; r++) {
		const struct stored *s = rec(r);
		uint32_t h = hour_of(s);

		if (h == 0 || h == 0xFFFFFFU || (check && !good(s))) {
			continue;
		}
		if (h > newest_hour) {
			newest_hour = h;
			newest = (int32_t)r;
		}
		if (h < earliest) {
			earliest = h;
			oldest = r;
		}
	}
}

static int scan(void)
{
	const struct header *x = (const struct header *)line_at(0);
	int err = 0;

	if (scanned) {
		return 0;
	}
	if (memcmp(x->magic, "ARH1", 4) != 0 || x->lines != LINES || x->line_size != LINE || x->crc != header_crc(x)) {
		err = format();         /* never used, or another layout: start empty */
		if (err) {
			return err;
		}
	}
	find_ends(false);
	if (newest >= 0 && (!good(rec((uint32_t)newest)) || !good(rec(oldest)))) {
		for (uint32_t r = 0; r < LINES && !err; r++) {
			if (!blank((const uint8_t *)rec(r)) && !good(rec(r))) {
				err = line_write(r + 1, ones);
			}
		}
		find_ends(true);
	}
	scanned = err == 0;
	return err;
}

static int32_t avg(int32_t sum, int n)
{
	return sum >= 0 ? (sum + n / 2) / n : -((-sum + n / 2) / n);
}

void archive_summarise(const struct history_entry *e, int n, struct archive_hour *out)
{
	int32_t sum[3] = { 0 };
	int count[3] = { 0 };

	*out = (struct archive_hour){
		.t = n > 0 ? e[0].t / ARCHIVE_HOUR_S * ARCHIVE_HOUR_S : 0,
		.temp_c10 = HISTORY_NO_TEMP, .temp_min_c10 = INT16_MAX, .temp_max_c10 = INT16_MIN,
		.rh_c10 = HISTORY_NO_RH, .rh_min_c10 = INT16_MAX, .rh_max_c10 = INT16_MIN,
		.mv = HISTORY_NO_MV, .readings = (uint8_t)MIN(n, 255),
	};
	for (int i = 0; i < n; i++) {
		out->flags |= e[i].flags & (HISTORY_F_USB | HISTORY_F_STOPPED);
		if (e[i].temp_c10 != HISTORY_NO_TEMP) {
			sum[0] += e[i].temp_c10;
			count[0]++;
			out->temp_min_c10 = MIN(out->temp_min_c10, e[i].temp_c10);
			out->temp_max_c10 = MAX(out->temp_max_c10, e[i].temp_c10);
		}
		if (e[i].rh_c10 >= 0) {
			sum[1] += e[i].rh_c10;
			count[1]++;
			out->rh_min_c10 = MIN(out->rh_min_c10, e[i].rh_c10);
			out->rh_max_c10 = MAX(out->rh_max_c10, e[i].rh_c10);
		}
		if (e[i].mv > 0) {
			sum[2] += e[i].mv;
			count[2]++;
		}
	}
	if (count[0]) {
		out->temp_c10 = (int16_t)avg(sum[0], count[0]);
	} else {
		out->temp_min_c10 = out->temp_max_c10 = HISTORY_NO_TEMP;
	}
	if (count[1]) {
		out->rh_c10 = (int16_t)avg(sum[1], count[1]);
	} else {
		out->rh_min_c10 = out->rh_max_c10 = HISTORY_NO_RH;
	}
	if (count[2]) {
		out->mv = (int16_t)avg(sum[2], count[2]);
	}
}

static uint8_t rh_half(int16_t rh_c10)
{
	return rh_c10 < 0 ? NO_HALF : (uint8_t)MIN((rh_c10 + 2) / 5, 200);
}

int archive_add(const struct archive_hour *h)
{
	uint32_t hour = h->t / ARCHIVE_HOUR_S;
	int err = scan();

	if (err) {
		return err;
	}
	if (hour == 0 || hour >= 0xFFFFFFU || h->readings == 0 || (newest >= 0 && hour <= newest_hour)) {
		return 0;
	}
	uint32_t r = newest < 0 ? 0 : ((uint32_t)newest + 1) % LINES;
	struct stored s = {
		.hour = { (uint8_t)hour, (uint8_t)(hour >> 8), (uint8_t)(hour >> 16) },
		.rh_half = { rh_half(h->rh_c10), rh_half(h->rh_min_c10), rh_half(h->rh_max_c10) },
		.mv_10 = h->mv <= 0 ? NO_HALF : (uint8_t)CLAMP((h->mv - 2500 + 5) / 10, 0, 254),
		.flags = h->flags & (HISTORY_F_USB | HISTORY_F_STOPPED),
		.readings = h->readings,
	};

	sys_put_le16((uint16_t)h->temp_c10, s.temp[0]);
	sys_put_le16((uint16_t)h->temp_min_c10, s.temp[1]);
	sys_put_le16((uint16_t)h->temp_max_c10, s.temp[2]);
	s.check = crc8_ccitt(0xFF, &s, offsetof(struct stored, check));
	err = line_write(r + 1, &s);
	if (err) {
		scanned = false;        /* read it back next time */
		return err;
	}
	if (newest < 0) {
		oldest = r;
	} else if (r == oldest) {
		oldest = (r + 1) % LINES;       /* the ring is full: that was the oldest hour */
	}
	newest = (int32_t)r;
	newest_hour = hour;
	return 1;
}

int archive_update(const struct history_entry *e, int n, uint32_t now)
{
	static struct history_entry real[ARCHIVE_HOUR_S / HISTORY_INTERVAL_S];
	uint32_t current = now / ARCHIVE_HOUR_S;
	int stored = 0, err = scan();

	if (err) {
		return err;
	}
	for (int i = 0, j; i < n; i = j) {
		uint32_t hour = e[i].t / ARCHIVE_HOUR_S;
		int m = 0;

		for (j = i; j < n && e[j].t / ARCHIVE_HOUR_S == hour; j++) {
			if (!(e[j].flags & HISTORY_F_DEMO) && m < (int)ARRAY_SIZE(real)) {
				real[m++] = e[j];
			}
		}
		if (m == 0 || hour >= current || (newest >= 0 && hour <= newest_hour)) {
			continue;
		}
		struct archive_hour h;

		archive_summarise(real, m, &h);
		err = archive_add(&h);
		if (err < 0) {
			return err;
		}
		stored += err;
	}
	return stored;
}

int archive_count(void)
{
	if (scan() || newest < 0) {
		return 0;
	}
	return (int)(((uint32_t)newest + LINES - oldest) % LINES + 1);
}

bool archive_get(int i, struct archive_hour *out)
{
	if (i < 0 || i >= archive_count()) {
		return false;
	}
	const struct stored *s = rec((oldest + (uint32_t)i) % LINES);

	if (!good(s)) {
		return false;
	}
	*out = (struct archive_hour){
		.t = hour_of(s) * ARCHIVE_HOUR_S,
		.temp_c10 = (int16_t)sys_get_le16(s->temp[0]),
		.temp_min_c10 = (int16_t)sys_get_le16(s->temp[1]),
		.temp_max_c10 = (int16_t)sys_get_le16(s->temp[2]),
		.rh_c10 = s->rh_half[0] == NO_HALF ? HISTORY_NO_RH : s->rh_half[0] * 5,
		.rh_min_c10 = s->rh_half[1] == NO_HALF ? HISTORY_NO_RH : s->rh_half[1] * 5,
		.rh_max_c10 = s->rh_half[2] == NO_HALF ? HISTORY_NO_RH : s->rh_half[2] * 5,
		.mv = s->mv_10 == NO_HALF ? HISTORY_NO_MV : 2500 + s->mv_10 * 10,
		.flags = s->flags,
		.readings = s->readings,
	};
	return true;
}

int archive_find(uint32_t t)
{
	int lo = 0, hi = archive_count();
	struct archive_hour h;

	while (lo < hi) {
		int mid = lo + (hi - lo) / 2;

		if (!archive_get(mid, &h) || h.t < t) {
			lo = mid + 1;
		} else {
			hi = mid;
		}
	}
	return lo;
}

uint32_t archive_newest(void)
{
	return scan() || newest < 0 ? 0 : newest_hour * ARCHIVE_HOUR_S;
}

int archive_cut(uint32_t t)
{
	int err = scan();

	while (!err && newest >= 0) {
		const struct stored *s = rec((uint32_t)newest);

		if (good(s) && hour_of(s) * ARCHIVE_HOUR_S < t) {
			newest_hour = hour_of(s);
			break;
		}
		err = line_write((uint32_t)newest + 1, ones);
		if ((uint32_t)newest == oldest) {
			newest = -1;
		} else {
			newest = (int32_t)(((uint32_t)newest + LINES - 1) % LINES);
		}
	}
	if (newest < 0) {
		newest_hour = 0;
	}
	if (err) {
		scanned = false;
	}
	return err;
}

int archive_clear(void)
{
	int err = 0;

	for (uint32_t r = 0; r < LINES && !err; r++) {
		if (!blank((const uint8_t *)rec(r))) {
			err = line_write(r + 1, ones);
		}
	}
	scanned = false;
	return err;
}
