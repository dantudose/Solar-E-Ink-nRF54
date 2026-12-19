/* The device's screens, drawn into a frame. The clock face follows layout "A" of LowPowerTemp-main
 * (src/ClockDisplay.cpp); the other screens and the button labels are this firmware's own.
 */
#ifndef UI_H
#define UI_H

#include <stdbool.h>
#include <stdint.h>
#include "archive.h"
#include "history.h"

struct ui_clock {
	bool time_ok;           /* false: the clock is not set; "--:--" and a hint are drawn instead */
	char time[6];           /* "HH:MM" */
	int wday, day, mon;     /* the date under it: weekday (0 = Sunday), day, month 1..12 */
	bool temp_ok;
	int32_t temp_milli;     /* thousandths of a degree Celsius */
	bool rh_ok;
	int32_t rh_milli;       /* thousandths of a percent */
	int battery_level;      /* percent */
	bool usb;               /* USB power present (it does not mean "charging") */
	bool bluetooth;         /* the readings are broadcast (BTHome): a Bluetooth sign in the status bar */
	bool clock12;           /* 12-hour time, "6:48 pm", in smaller digits so that "12:59 pm" fits */
};

/* The language of every screen: LANG_RO (the default) or LANG_EN, see timeutil.h */
void ui_set_language(int lang);

void ui_draw_clock(uint8_t *frame, const struct ui_clock *d);

/* Labels for the three buttons, drawn over the top of whatever the frame holds, each under its
 * button (BTN0, BTN1, BTN2 from left to right). The words come from the current language; plus and
 * minus are drawn as signs.
 */
enum ui_label { UI_LABEL_NONE, UI_LABEL_INFO, UI_LABEL_SETTINGS, UI_LABEL_GRAPHS, UI_LABEL_OK, UI_LABEL_DONE,
		UI_LABEL_MINUS, UI_LABEL_PLUS, UI_LABEL_MANUAL, UI_LABEL_OFF, UI_LABEL_CANCEL,
		UI_LABEL_DAY, UI_LABEL_WEEK, UI_LABEL_TEMP, UI_LABEL_RH, UI_LABEL_BATTERY, UI_LABEL_MONTH, UI_LABEL_YEAR };
void ui_draw_labels(uint8_t *frame, enum ui_label btn0, enum ui_label btn1, enum ui_label btn2);

struct ui_details {
	bool battery_ok;
	int32_t battery_mv;
	int battery_level;
	bool range_ok;                          /* today's lowest and highest readings */
	int32_t temp_min_milli, temp_max_milli;
	int rh_min, rh_max;                     /* percent */
	int charger;                            /* enum ui_charger */
	const char *version;                    /* firmware version, "1.0.0" (clock/VERSION) */
	int build_year, build_mon, build_day;   /* firmware date */
};

/* The solar charger's status lines: not read, its switch to the battery open, its converter switching
 * (charging), or stopped for 600 ms (at its end-of-charge voltage: full)
 */
enum ui_charger { UI_CHARGER_UNKNOWN, UI_CHARGER_DISCONNECTED, UI_CHARGER_CHARGING, UI_CHARGER_FULL };

void ui_draw_details(uint8_t *frame, const struct ui_details *d);

enum { UI_SET_HOUR, UI_SET_MINUTE, UI_SET_FORMAT, UI_SET_DAY, UI_SET_MONTH, UI_SET_YEAR, UI_SET_ZONE, UI_SET_LANG, UI_SET_BTHOME,
       UI_SET_COUNT };

struct ui_settings {
	int hour, min, day, mon, year;
	int zone;               /* winter offset from UTC, hours */
	int dst_rule;           /* DST_...: "winter" is written after the zone only if the zone has a summer time */
	int lang;               /* LANG_RO or LANG_EN; the page itself is drawn in the current language */
	int bthome;             /* 1: the readings are broadcast over Bluetooth (BTHome) */
	int clock12;            /* 1: 12-hour time (the hour is still 0..23 here) */
	int active;             /* UI_SET_...: the field the buttons change */
};

void ui_draw_settings(uint8_t *frame, const struct ui_settings *s);

/* since: "HH:MM" of the last update, or NULL */
void ui_draw_battery_empty(uint8_t *frame, const char *since);

/* Phone setup: a QR code of `url` (the setup page, with this clock's name and code), the code itself
 * for typing in by hand, and `site`, the page's address without the code. The top row is left free
 * for the button labels.
 */
void ui_draw_setup(uint8_t *frame, const char *url, const char *code, const char *site);

/* Ship mode: CONFIRM asks before switching off (labels on top); OWNER is what a clock switched off from
 * the menu shows, FACTORY what a new clock shows in its box.
 */
enum ui_off { UI_OFF_CONFIRM, UI_OFF_OWNER, UI_OFF_FACTORY };
void ui_draw_off(uint8_t *frame, enum ui_off kind);

/* A graph of one reading, over the last 24 hours or 7 days from the five-minute history, or over the last
 * 30 days or year from the hourly archive: a line that breaks where readings are missing, from the archive
 * with a gray band from the lowest reading to the highest, a scale that fits the readings shown, local
 * hours, weekdays, dates or months under it, and for the battery a bar where USB power was present. The
 * top row is left free for the button labels.
 */
#define UI_GRAPH_HOURLY_S (8 * 86400U)  /* a longer span comes from the archive */

enum { UI_GRAPH_TEMP, UI_GRAPH_RH, UI_GRAPH_BATTERY, UI_GRAPH_COUNT };

struct ui_graph {
	int kind;                       /* UI_GRAPH_... */
	uint32_t now;                   /* UTC at the right edge */
	uint32_t span_s;                /* from the left edge to the right one */
	int tz_std_hours, dst_rule;     /* local time, for the hours and days under the graph */
	const struct history_entry *e;  /* the history, oldest first */
	int n;
	bool (*hour)(int i, struct archive_hour *out);  /* the archive: its i-th oldest hour, false if none */
	int hours;
};

void ui_draw_graph(uint8_t *frame, const struct ui_graph *g);

/* Battery percentage from its voltage: the "sigmoidal" curve of the BatterySense library (3.0 to 4.2 V),
 * scaled so that where the solar charger stops (about 4.03 V) is 100 % */
int ui_battery_level(int32_t mv);

#endif
