/* The device's screens, drawn into a frame. The clock face follows layout "A" of LowPowerTemp-main
 * (src/ClockDisplay.cpp); the other screens and the button labels are this firmware's own.
 */
#ifndef UI_H
#define UI_H

#include <stdbool.h>
#include <stdint.h>

struct ui_clock {
	bool time_ok;           /* false: the clock is not set; "--:--" and a hint are drawn instead */
	char time[6];           /* "HH:MM" */
	char date[24];          /* from romanian_date() */
	bool temp_ok;
	int32_t temp_milli;     /* thousandths of a degree Celsius */
	bool rh_ok;
	int32_t rh_milli;       /* thousandths of a percent */
	int battery_level;      /* percent */
	bool usb;               /* USB power present (it does not mean "charging") */
	bool radio_enabled;     /* status dot and label, top left; nothing is drawn while the radio is off */
	bool radio_connected;
};

void ui_draw_clock(uint8_t *frame, const struct ui_clock *d);

/* Labels for the three buttons, drawn over the top of whatever the frame holds, each under its
 * button (BTN0, BTN1, BTN2 from left to right). NULL: no label. "+" and "-" are drawn as signs.
 */
void ui_draw_labels(uint8_t *frame, const char *btn0, const char *btn1, const char *btn2);

struct ui_details {
	bool battery_ok;
	int32_t battery_mv;
	int battery_level;
	bool range_ok;                          /* today's lowest and highest readings */
	int32_t temp_min_milli, temp_max_milli;
	int rh_min, rh_max;                     /* percent */
	int build_year, build_mon, build_day;   /* firmware date */
};

void ui_draw_details(uint8_t *frame, const struct ui_details *d);

enum { UI_SET_HOUR, UI_SET_MINUTE, UI_SET_DAY, UI_SET_MONTH, UI_SET_YEAR, UI_SET_ZONE, UI_SET_COUNT };

struct ui_settings {
	int hour, min, day, mon, year;
	int zone;               /* winter offset from UTC, hours */
	int active;             /* UI_SET_...: the field the buttons change */
};

void ui_draw_settings(uint8_t *frame, const struct ui_settings *s);

/* since: "HH:MM" of the last update, or NULL */
void ui_draw_battery_empty(uint8_t *frame, const char *since);

/* Battery percentage from its voltage: the "sigmoidal" curve of the BatterySense library, 3.0 to 4.2 V */
int ui_battery_level(int32_t mv);

#endif
