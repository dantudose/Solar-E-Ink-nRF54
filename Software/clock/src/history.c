/* The history in the FRAM (history.h). Layout: fram_map.h.
 *
 * Writing an entry is two FRAM writes: the entry into the free place after the newest, then the
 * header that counts it. A power cut between the two loses only that entry. The header is kept in
 * two copies written in turn, so a cut in the middle of a header write leaves the other copy, one
 * entry older. Of two good copies the one with the later sequence number counts.
 */
#include "history.h"
#include "board.h"
#include "epd.h"
#include "fram_map.h"
#include "state.h"

#include <stddef.h>
#include <string.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/crc.h>
#include <zephyr/sys/util.h>
#include <zephyr/toolchain.h>

/* An entry as stored: 8 bytes */
struct stored {
	uint8_t slot[3];        /* five-minute steps after the header's base */
	uint8_t temp[2];        /* tenths of a degree, signed */
	uint8_t rh_half;        /* half percent steps, 0 to 200; 0xFF: no reading */
	uint8_t mv_10;          /* (mV - 2500) / 10; 0xFF: no reading */
	uint8_t flags;
} __packed;

struct header {
	uint8_t magic[4];       /* "HIS1" */
	uint32_t seq;           /* one more at every write */
	uint32_t base;          /* the five minutes (UTC / 300) that slot 0 stands for */
	uint32_t newest;        /* slot of the newest entry */
	uint16_t head;          /* where the next entry goes */
	uint16_t count;         /* entries stored, up to the capacity */
	uint16_t capacity;      /* the layout it was written with: a firmware with another one */
	uint8_t entry_size;     /*   starts afresh */
	uint8_t reserved;
	uint16_t crc;           /* CRC-16 of the bytes before it */
} __packed;

#define HEADER_SLOT 32U
#define SLOT_MAX    0xFFFFFFU   /* 159 years of five minutes */
#define CHUNK       32          /* entries per FRAM read */

BUILD_ASSERT(sizeof(struct stored) == 8, "an entry is 8 bytes");
BUILD_ASSERT(sizeof(struct header) <= HEADER_SLOT, "the header does not fit its place");
BUILD_ASSERT(FRAM_FRAME_AT + EPD_BYTES <= FRAM_STATE_AT, "the frame runs into the settings");
BUILD_ASSERT(FRAM_STATE_AT + sizeof(struct ui_state) <= FRAM_HISTORY_HEADER_AT, "the settings run into the history");
BUILD_ASSERT(FRAM_HISTORY_HEADER_AT + 2 * HEADER_SLOT <= FRAM_HISTORY_HEADER_END, "two headers do not fit");
BUILD_ASSERT(FRAM_HISTORY_HEADER_END <= FRAM_HISTORY_AT, "the header runs into the entries");
BUILD_ASSERT(FRAM_HISTORY_AT + HISTORY_CAPACITY * sizeof(struct stored) <= FRAM_SIZE,
	     "the history runs past the end of the FRAM");

static struct header h;
static bool loaded;             /* h is what the FRAM holds */

static uint16_t header_crc(const struct header *x)
{
	return crc16_itu_t(0xFFFF, (const uint8_t *)x, offsetof(struct header, crc));
}

static bool header_good(const struct header *x)
{
	return memcmp(x->magic, "HIS1", 4) == 0 && x->crc == header_crc(x) && x->capacity == HISTORY_CAPACITY &&
	       x->entry_size == sizeof(struct stored) && x->head < HISTORY_CAPACITY && x->count <= HISTORY_CAPACITY;
}

static void header_reset(uint32_t seq)
{
	memset(&h, 0, sizeof(h));
	memcpy(h.magic, "HIS1", 4);
	h.seq = seq;
	h.capacity = HISTORY_CAPACITY;
	h.entry_size = sizeof(struct stored);
}

static int load(void)
{
	struct header copy[2];

	if (loaded) {
		return 0;
	}
	for (uint32_t i = 0; i < 2; i++) {
		int err = fram_read(FRAM_HISTORY_HEADER_AT + i * HEADER_SLOT, (uint8_t *)&copy[i], sizeof(copy[i]));

		if (err) {
			return err;
		}
	}
	bool good0 = header_good(&copy[0]), good1 = header_good(&copy[1]);

	if (good0 && (!good1 || (int32_t)(copy[0].seq - copy[1].seq) > 0)) {
		h = copy[0];
	} else if (good1) {
		h = copy[1];
	} else {
		header_reset(0);        /* nothing stored yet, or another layout: start empty */
	}
	loaded = true;
	return 0;
}

static int save(void)
{
	h.seq++;
	h.crc = header_crc(&h);
	int err = fram_write(FRAM_HISTORY_HEADER_AT + (h.seq & 1U) * HEADER_SLOT, (const uint8_t *)&h, sizeof(h));

	if (err) {
		loaded = false;         /* read it back next time */
	}
	return err;
}

int history_add(const struct history_entry *e)
{
	uint32_t slot = e->t / HISTORY_INTERVAL_S;
	int err = load();

	if (err) {
		return err;
	}
	if (h.count > 0 && slot <= h.base + h.newest) {
		return 0;               /* these five minutes have their entry */
	}
	if (h.count > 0 && slot - h.base > SLOT_MAX) {
		h.count = 0;            /* too far on to count from the old base */
	}
	if (h.count == 0) {
		h.base = slot;
		h.head = 0;
	}
	uint32_t rel = slot - h.base;
	struct stored s = {
		.slot = { (uint8_t)rel, (uint8_t)(rel >> 8), (uint8_t)(rel >> 16) },
		.rh_half = e->rh_c10 < 0 ? 0xFF : (uint8_t)MIN((e->rh_c10 + 2) / 5, 200),
		.mv_10 = e->mv <= 0 ? 0xFF : (uint8_t)CLAMP((e->mv - 2500 + 5) / 10, 0, 254),
		.flags = e->flags,
	};

	sys_put_le16((uint16_t)e->temp_c10, s.temp);
	err = fram_write(FRAM_HISTORY_AT + h.head * sizeof(s), (const uint8_t *)&s, sizeof(s));
	if (err) {
		return err;
	}
	h.head = (h.head + 1) % HISTORY_CAPACITY;
	h.count = MIN(h.count + 1, HISTORY_CAPACITY);
	h.newest = rel;
	err = save();
	return err ? err : 1;
}

bool history_due(uint32_t utc)
{
	return load() != 0 || h.count == 0 || utc / HISTORY_INTERVAL_S > h.base + h.newest;
}

uint32_t history_newest(void)
{
	return load() != 0 || h.count == 0 ? 0 : (h.base + h.newest) * HISTORY_INTERVAL_S;
}

int history_read(struct history_entry *out, int max)
{
	static struct stored buf[CHUNK];
	int err = load();

	if (err) {
		return err;
	}
	int n = MIN((int)h.count, max);
	/* the newest n: skip the oldest count - n */
	uint32_t at = (h.head + HISTORY_CAPACITY - n) % HISTORY_CAPACITY;

	for (int done = 0; done < n; ) {
		int chunk = MIN(MIN(n - done, CHUNK), (int)(HISTORY_CAPACITY - at));

		err = fram_read(FRAM_HISTORY_AT + at * sizeof(buf[0]), (uint8_t *)buf, chunk * sizeof(buf[0]));
		if (err) {
			return err;
		}
		for (int i = 0; i < chunk; i++) {
			const struct stored *s = &buf[i];
			uint32_t rel = s->slot[0] | (uint32_t)s->slot[1] << 8 | (uint32_t)s->slot[2] << 16;

			out[done + i] = (struct history_entry){
				.t = (h.base + rel) * HISTORY_INTERVAL_S,
				.temp_c10 = (int16_t)sys_get_le16(s->temp),
				.rh_c10 = s->rh_half == 0xFF ? HISTORY_NO_RH : s->rh_half * 5,
				.mv = s->mv_10 == 0xFF ? HISTORY_NO_MV : 2500 + s->mv_10 * 10,
				.flags = s->flags,
			};
		}
		at = (at + chunk) % HISTORY_CAPACITY;
		done += chunk;
	}
	return n;
}

int history_shift(int32_t delta_s)
{
	int32_t half = HISTORY_INTERVAL_S / 2;
	int32_t steps = (delta_s >= 0 ? delta_s + half : delta_s - half) / (int32_t)HISTORY_INTERVAL_S;
	int err;

	if (steps == 0) {
		return 0;
	}
	err = load();
	if (err || h.count == 0) {
		return err;
	}
	if (steps < 0 && (uint32_t)-steps > h.base) {
		return history_clear();
	}
	h.base += (uint32_t)steps;
	return save();
}

int history_clear(void)
{
	int err = load();

	header_reset(err ? 0 : h.seq);
	loaded = true;
	return save();
}
