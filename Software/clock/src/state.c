#include "state.h"
#include "board.h"
#include "epd.h"

#include <stddef.h>
#include <string.h>
#include <zephyr/sys/crc.h>
#include <zephyr/sys/util.h>

#define ROW_BYTES (EPD_W / 8)

static uint16_t record_crc(const struct ui_state *s)
{
	return crc16_itu_t(0xFFFF, (const uint8_t *)s, offsetof(struct ui_state, crc16));
}

bool state_load(struct ui_state *s)
{
	bool read_ok = fram_read(STATE_AT, (uint8_t *)s, sizeof(*s)) == 0;

	if (read_ok && memcmp(s->magic, "SEU7", 4) == 0 && s->crc16 == record_crc(s)) {
		return true;
	}
	/* A record of an earlier firmware is this one cut short before the fields added since, followed
	 * by its checksum. Keep it (time zone, panel settings, statistics); the new fields start at 0:
	 * Romanian, EU summer time, no automatic setup, not in ship mode, no Bluetooth broadcast,
	 * 24-hour time.
	 */
	static const struct {
		char magic[5];
		size_t len;
	} older[] = {
		{ "SEU2", offsetof(struct ui_state, lang) },
		{ "SEU3", offsetof(struct ui_state, dst_rule) },
		{ "SEU4", offsetof(struct ui_state, ship) },
		{ "SEU5", offsetof(struct ui_state, bthome) },
		{ "SEU6", offsetof(struct ui_state, clock12) },
	};
	const uint8_t *raw = (const uint8_t *)s;

	for (size_t i = 0; read_ok && i < ARRAY_SIZE(older); i++) {
		size_t len = older[i].len;

		if (memcmp(s->magic, older[i].magic, 4) == 0 &&
		    (uint16_t)(raw[len] | raw[len + 1] << 8) == crc16_itu_t(0xFFFF, raw, len)) {
			memset((uint8_t *)s + len, 0, offsetof(struct ui_state, crc16) - len);
			memcpy(s->magic, "SEU7", 4);
			return true;
		}
	}
	memset(s, 0, sizeof(*s));
	memcpy(s->magic, "SEU7", 4);
	s->setup_boots = STATE_SETUP_BOOTS_NEW;
	s->tz_std_hours = 2;                    /* Romania: EET in winter */
	s->partial_mode = EPD_PARTIAL_STOCK_THEN_DISCHARGE;
	s->partial_hold_20ms = 25;              /* 500 ms: the combination that was clean on battery */
	s->discharge_frame_rate = 0x00;         /* slowest: see epd.c */
	s->settle_10ms = 10;                    /* 100 ms */
	return false;
}

int state_save(struct ui_state *s)
{
	s->crc16 = record_crc(s);
	return fram_write(STATE_AT, (const uint8_t *)s, sizeof(*s));
}

int state_frame_load(uint8_t *frame)
{
	return fram_read(STATE_FRAME_AT, frame, EPD_BYTES);
}

int state_frame_save(const uint8_t *frame, const uint8_t *previous)
{
	if (previous == NULL) {
		return fram_write(STATE_FRAME_AT, frame, EPD_BYTES);
	}
	for (int row = 0; row < EPD_H_PX; row++) {
		if (memcmp(&frame[row * ROW_BYTES], &previous[row * ROW_BYTES], ROW_BYTES) == 0) {
			continue;
		}
		int first = row;

		while (row + 1 < EPD_H_PX &&
		       memcmp(&frame[(row + 1) * ROW_BYTES], &previous[(row + 1) * ROW_BYTES], ROW_BYTES) != 0) {
			row++;
		}
		int err = fram_write(STATE_FRAME_AT + first * ROW_BYTES, &frame[first * ROW_BYTES],
				     (row - first + 1) * ROW_BYTES);
		if (err) {
			return err;
		}
	}
	return 0;
}

uint32_t state_frame_crc(const uint8_t *frame)
{
	return crc32_ieee(frame, EPD_BYTES);
}
