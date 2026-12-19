/* Setting the clock from a phone, over Bluetooth LE.
 *
 * While the setup screen is open the clock advertises as "Solar E-Ink XXXX" with one service. The
 * setup page (Web Bluetooth, see PHONE_SETUP_SITE) writes the time, the time zone, the language and the
 * time format to it, together with this clock's 4-digit code from the screen, then reads back whether
 * the clock took them. The radio is off at all other times.
 */
#ifndef PHONE_H
#define PHONE_H

#include <stdbool.h>
#include <stdint.h>

#define PHONE_SETUP_SITE "dantudose.github.io/solar-e-ink/setup"

struct phone_setup {
	uint32_t utc;                   /* seconds since 1970 */
	int8_t std_offset_h;            /* standard (winter) offset from UTC */
	uint8_t dst_rule;               /* DST_... (timeutil.h) */
	uint8_t lang;                   /* LANG_... (timeutil.h) */
	int8_t bthome;                  /* 1: broadcast the readings, 0: do not, -1: not sent (leave as it is) */
	int8_t clock12;                 /* 1: 12-hour time, 0: 24-hour, -1: not sent (leave as it is) */
};

/* This clock's name suffix ("A1B2") and code ("4821"), both derived from the chip's device ID */
void phone_ids(char name[5], char code[5]);

int phone_start(void);          /* Bluetooth on (the first time) and advertising; 0 or an error */
void phone_poll(void);          /* call often while the setup screen is open */
void phone_stop(void);          /* no advertising; a connected phone is disconnected */
bool phone_connected(void);

/* True once for every write the clock accepted, with what was written */
bool phone_take(struct phone_setup *setup);

#endif
