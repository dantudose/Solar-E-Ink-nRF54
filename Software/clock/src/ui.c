/*
 * The clock face is a port of LowPowerTemp-main's clock screen (src/ClockDisplay.cpp, GPL v3): its
 * fonts, status row and text placement, drawn with the Adafruit GFX algorithms in gfx.c. Changed here:
 * the time's digits stand in fixed cells, the two readings are centred in two equal columns with this
 * firmware's own icons, and the face can say that the clock is not set. The button labels and the
 * details, settings and battery-empty screens are new.
 */
#include "ui.h"
#include "epd.h"
#include "gfx.h"
#include "timeutil.h"

#include <stdio.h>
#include <string.h>
#include <zephyr/sys/util.h>

#include "Roboto_Regular9pt_ro.h"
#include "Roboto_Battery17px.h"
#include "Roboto_Regular17pt_ro.h"
#include "Roboto_Regular22pt7b.h"
#include "roboto_regular70pt_digits.h"
#include "roboto_regular78pt_digits.h"
#include "SensorIcons2.h"
#include "UsbBadge.h"
#include "StatusIcons.h"
#include "qrcodegen.h"

#define STATUS_CENTER_Y   18
#define TIME_BASELINE     164
#define DATE_BASELINE     218
#define RULE_Y            232
#define READING_BASELINE  280
#define ICON_Y            248           /* the 40 px icons are centred on the 24 px high digits */
#define ICON_GAP          8
#define MARGIN            24

/* The buttons are in the case's top wall, above the screen. Seen from the front, BTN0 is 1.1 mm left
 * of the middle and BTN1 and BTN2 follow 15 mm apart to the right (board and case drawings); the
 * screen's 400 pixels are 84.8 mm wide and centred 0.15 mm right of the case's middle.
 */
static const int button_x[3] = { 194, 265, 336 };
#define TAB_W 64
#define TAB_H 27

/* UTF-8 text -> the fonts' character codes: ASCII, 0x7F = â, 0x80 = ț, 0x81 = ă. No other accented
 * letter exists in these fonts. The result is valid until the next call.
 */
static const char *ro(const char *utf8)
{
	static char out[64];
	size_t n = 0;

	for (const unsigned char *p = (const unsigned char *)utf8; *p && n < sizeof(out) - 1; p++) {
		if (p[0] == 0xC3 && p[1] == 0xA2) {
			out[n++] = 0x7F;
			p++;
		} else if (p[0] == 0xC8 && p[1] == 0x9B) {
			out[n++] = (char)0x80;
			p++;
		} else if (p[0] == 0xC4 && p[1] == 0x83) {
			out[n++] = (char)0x81;
			p++;
		} else {
			out[n++] = (char)*p;
		}
	}
	out[n] = '\0';
	return out;
}

/* Every word on the screens, in both languages. The fonts have no î, ș or accented capitals, so the
 * Romanian wording is chosen to do without them.
 */
enum { T_NOT_SET, T_INFO, T_SETTINGS_BUTTON, T_GRAPHS, T_OK, T_DONE,
       T_DETAILS, T_BATTERY, T_TEMP_TODAY, T_RH_TODAY, T_FIRMWARE,
       T_SETTINGS, T_TIME, T_DATE, T_ZONE, T_WINTER, T_LANGUAGE, T_HINT_NEXT, T_HINT_SAVE,
       T_EMPTY, T_EMPTY_HINT_1, T_EMPTY_HINT_2, T_STOPPED_AT,
       T_MANUAL, T_SETUP_1, T_SETUP_2, T_SETUP_3, T_CODE, T_NO_PHONE_1, T_NO_PHONE_2, T_NO_PHONE_3,
       T_OFF, T_CANCEL, T_OFF_QUESTION, T_OFF_TITLE, T_OFF_KEEPS, T_OFF_HINT_1, T_OFF_HINT_2, T_WELCOME_HINT,
       T_BLUETOOTH, T_SWITCHED_OFF, T_SWITCHED_ON,
       T_DAY, T_WEEK, T_TEMP_SHORT, T_RH_SHORT, T_TEMPERATURE, T_HUMIDITY, T_LAST_DAY, T_LAST_WEEK,
       T_NO_DATA, T_NO_DATA_HINT, T_CHARGER_CHARGING, T_CHARGER_FULL, T_CHARGER_DISCONNECTED,
       T_MONTH, T_YEAR, T_LAST_MONTH, T_LAST_YEAR, T_NO_DATA_HINT_HOURLY, T_COUNT };

static const char *const texts[LANG_COUNT][T_COUNT] = {
	[LANG_RO] = {
		"Ora nu este setată", "Info", "Setări", "Grafice", "OK", "Gata",
		"Detalii", "Baterie", "Temp. azi", "Umid. azi", "Firmware",
		"Setări", "Ora", "Data", "Fus orar", "iarna", "Limba", "OK trece la câmpul următor", "Gata salvează",
		"Baterie descărcată", "Puneți ceasul la lumină", "sau conectați un cablu USB.", "Oprit la",
		"Manual", "Scanați codul cu", "telefonul, apoi", "apăsați Conectare.", "Cod", "Fără telefon:", "apăsați Manual", "pentru setare.",
		"Oprire", "Anulare", "Opriți ceasul?", "Ceas oprit", "Ora rămâne setată.", "Apăsați orice buton ca să", "porniți ceasul.",
		"Apoi setați-l cu telefonul.",
		"Bluetooth", "Oprit", "Pornit",
		"24 h", "7 zile", "Temp.", "Umid.", "Temperatură", "Umiditate", "ultimele 24 de ore", "ultimele 7 zile",
		"Fără date", "O citire la fiecare 5 minute",
		"Regulator: baterie conectată, activ", "Regulator: baterie conectată, plină", "Regulator: baterie deconectată",
		"30 zile", "1 an", "ultimele 30 de zile", "ultimele 12 luni", "O medie la fiecare oră",
	},
	[LANG_EN] = {
		"Time is not set", "Info", "Setup", "Graphs", "OK", "Done",
		"Details", "Battery", "Temp. today", "Humid. today", "Firmware",
		"Settings", "Time", "Date", "Time zone", "winter", "Language", "OK moves to the next field", "Done saves",
		"Battery empty", "Put the clock in the light", "or connect a USB cable.", "Stopped at",
		"Manual", "Scan the code with", "your phone, then", "tap Connect.", "Code", "No phone? Press", "Manual to set it", "by hand.",
		"Off", "Cancel", "Switch it off?", "Clock off", "It keeps the time.", "Press any button to", "switch it on.",
		"Then set it up with your phone.",
		"Bluetooth", "Off", "On",
		"24 h", "7 days", "Temp.", "Humid.", "Temperature", "Humidity", "last 24 hours", "last 7 days",
		"No readings", "One reading every 5 minutes",
		"Charger: battery connected, charging", "Charger: battery connected, full", "Charger: battery disconnected",
		"30 days", "1 year", "last 30 days", "last 12 months", "One average every hour",
	},
};
static const char *const language_name[LANG_COUNT] = { "Română", "English" };  /* each in its own language */
static int lang = LANG_RO;

#define T(id) ro(texts[lang][id])

void ui_set_language(int language)
{
	lang = language == LANG_EN ? LANG_EN : LANG_RO;
}

/* The visible glyphs centred on cx */
static void centered_at(const char *text, int cx, int baseline)
{
	int left, top, width, height;

	gfx_text_bounds(text, &left, &top, &width, &height);
	gfx_cursor(cx - width / 2 - left, baseline);
	gfx_print(text);
}

static void centered(const char *text, int baseline)
{
	int left, top, width, height;

	gfx_text_bounds(text, &left, &top, &width, &height);
	gfx_cursor((EPD_W - width) / 2 - left, baseline);
	gfx_print(text);
}

/* Align the visible glyphs with the gauge, independent of the font's bearings */
static void right_aligned_centered(const char *text, int right, int center_y)
{
	int left, top, width, height;

	gfx_text_bounds(text, &left, &top, &width, &height);
	gfx_cursor(right - width - left, center_y - height / 2 - top);
	gfx_print(text);
}

/* 29 px body + 4 px terminal, 17 px high */
static void battery(int x, int y, int level)
{
	int fill = (level * 23 + 50) / 100;

	gfx_round_rect(x, y, 29, 17, 2);
	gfx_fill_rect(x + 29, y + 5, 4, 7);
	if (fill > 0) {
		gfx_fill_rect(x + 3, y + 3, fill, 11);
	}
}

/* Is the centre of pixel (px, py) of the bolt's 12 x 16 box inside the bolt? Corners in half pixels. */
static bool in_bolt(int px, int py)
{
	static const int8_t c[][2] = { { 12, 0 }, { 2, 18 }, { 10, 18 }, { 7, 31 }, { 22, 11 }, { 14, 11 }, { 20, 0 } };
	int x = 2 * px + 1, y = 2 * py + 1;
	bool in = false;

	for (size_t i = 0, j = ARRAY_SIZE(c) - 1; i < ARRAY_SIZE(c); j = i++) {
		if ((c[i][1] > y) != (c[j][1] > y) &&
		    ((x - c[i][0]) * (c[j][1] - c[i][1]) < (c[j][0] - c[i][0]) * (y - c[i][1])) == (c[j][1] > c[i][1])) {
			in = !in;
		}
	}
	return in;
}

/* A lightning bolt over the battery symbol at x, y: white with a black edge, so that it shows on the
 * filled and on the empty part of the battery alike
 */
static void bolt(int x, int y)
{
	for (int pass = 0; pass < 2; pass++) {
		gfx_ink(pass == 0);
		for (int py = -1; py <= 16; py++) {
			for (int px = -1; px <= 12; px++) {
				bool hit = in_bolt(px, py);

				for (int d = 0; pass == 0 && d < 9 && !hit; d++) {
					hit = in_bolt(px + d % 3 - 1, py + d / 3 - 1);
				}
				if (hit) {
					gfx_pixel(x + 9 + px, y + 1 + py);
				}
			}
		}
	}
	gfx_ink(1);
}

/* One decimal, rounded half away from zero */
static void format_tenths(int32_t milli, char *text, size_t size)
{
	int32_t tenths = milli >= 0 ? (milli + 50) / 100 : -((-milli + 50) / 100);

	snprintf(text, size, "%s%d.%d", tenths < 0 ? "-" : "", (int)(tenths < 0 ? -tenths : tenths) / 10,
		 (int)(tenths < 0 ? -tenths : tenths) % 10);
}

/* The time in fixed cells: the font's digits all advance by the same amount, so with the string
 * placed by its advance width (not by its ink) the colon and every digit stay where they are from
 * one minute to the next. Without a valid time: a bar in each digit cell.
 */
#define TIME_MID_Y   108                /* middle of the 78 pt digits: the 12-hour ones are centred on it too */
#define AMPM_GAP     4                  /* after the last digit cell, which has some blank of its own */
#define TIME_RIGHT   (EPD_W - 12)       /* where the ink may end, as with the 24-hour time */

/* 12-hour time: "6:48 pm", with am / pm in the readings' font, hanging to the right of the centred h:mm.
 * In 70 pt digits, as "12:59 pm" is too wide for the 78 pt ones, and even so 10, 11 and 12 o'clock move
 * left as far as am / pm needs. The leading 1 of 10, 11 and 12 gets a narrow cell of its own, the rest
 * stays in fixed cells.
 */
static void draw_time_12h(const char *time)
{
	const GFXfont *f = &roboto_regular70pt_digits;
	const GFXglyph *zero = &f->glyph['0' - f->first], *one = &f->glyph['1' - f->first], *colon = &f->glyph[':' - f->first];
	int hour = (time[0] - '0') * 10 + time[1] - '0', h = hour % 12 == 0 ? 12 : hour % 12;
	const char *ampm = hour < 12 ? "am" : "pm";
	int lead = h >= 10 ? one->xOffset + one->width + 2 : 0;    /* the usual gap between the digits' ink */
	int blank = h >= 10 ? one->xOffset : zero->xOffset;     /* left of the first digit's ink */
	int right_blank = zero->xAdvance - zero->xOffset - zero->width;
	int digits = lead + 3 * zero->xAdvance + colon->xAdvance;
	int baseline = TIME_MID_Y - zero->yOffset / 2, x, ampm_w;
	char text[8];

	gfx_font(&Roboto_Regular17pt_ro);
	ampm_w = gfx_text_width(ampm);
	x = (EPD_W - (digits - blank - right_blank)) / 2 - blank;          /* the digits' ink centred */
	x = MIN(x, TIME_RIGHT - digits - AMPM_GAP - ampm_w);            /* unless am / pm would not fit */
	gfx_cursor(x + digits + AMPM_GAP, baseline);
	gfx_print(ampm);
	gfx_font(f);
	if (lead) {
		gfx_cursor(x, baseline);
		gfx_print("1");
	}
	snprintf(text, sizeof(text), "%d:%s", h % 10, time + 3);
	gfx_cursor(x + lead, baseline);
	gfx_print(text);
}

static void draw_time(const char *time, bool ok, bool clock12)
{
	const GFXfont *f = &roboto_regular78pt_digits;
	const GFXglyph *zero = &f->glyph['0' - f->first], *colon = &f->glyph[':' - f->first];
	int x = (EPD_W - 4 * zero->xAdvance - colon->xAdvance) / 2;

	if (ok && clock12) {
		draw_time_12h(time);
		return;
	}
	gfx_font(f);
	if (ok) {
		gfx_cursor(x, TIME_BASELINE);
		gfx_print(time);
		return;
	}
	int bar_w = zero->width * 3 / 5, bar_h = 14;
	int mid_y = TIME_BASELINE + zero->yOffset + zero->height / 2;

	for (int i = 0; i < 4; i++) {
		int cell = x + i * zero->xAdvance + (i >= 2 ? colon->xAdvance : 0);

		gfx_fill_rect(cell + zero->xOffset + (zero->width - bar_w) / 2, mid_y - bar_h / 2, bar_w, bar_h);
	}
	gfx_cursor(x + 2 * zero->xAdvance, TIME_BASELINE);
	gfx_print(":");
}

/* The thermometer icon with its mercury column: empty at -10 C, full at 40 C */
static void thermometer(int x, int y, bool ok, int32_t milli)
{
	gfx_bitmap(x, y, THERMO_BITMAP, THERMO_WIDTH, THERMO_HEIGHT);
	if (ok) {
		int span = THERMO_COLUMN_BOTTOM - THERMO_COLUMN_TOP;
		int rows = (int)((CLAMP(milli, -10000, 40000) + 10000) * span / 50000);

		gfx_fill_rect(x + THERMO_COLUMN_X, y + THERMO_COLUMN_BOTTOM - rows, THERMO_COLUMN_W, rows);
	}
}

/* Print a number in the reading font, followed by the degree sign and C. Returns the width used. */
#define DEGREE_C_EXTRA 12
static int degrees_width(const char *number)
{
	return gfx_text_width(number) + DEGREE_C_EXTRA + gfx_text_width("C");
}

static void print_degrees(const char *number, int x, int baseline)
{
	gfx_cursor(x, baseline);
	gfx_print(number);
	int number_right = gfx_cursor_x();

	gfx_fill_circle(number_right + 5, baseline - 20, 4);            /* degree sign: a 2 px ring */
	gfx_ink(0);
	gfx_fill_circle(number_right + 5, baseline - 20, 2);
	gfx_ink(1);
	gfx_cursor(number_right + DEGREE_C_EXTRA, baseline);
	gfx_print("C");
}

/* Temperature and humidity, each centred in its half of the screen */
static void draw_readings(const struct ui_clock *d)
{
	char text[12];
	int x;

	gfx_font(&Roboto_Regular17pt_ro);
	if (d->temp_ok && d->temp_milli >= -40000 && d->temp_milli <= 85000) {
		format_tenths(d->temp_milli, text, sizeof(text));
	} else {
		snprintf(text, sizeof(text), "--.-");
	}
	x = EPD_W / 4 - (THERMO_WIDTH + ICON_GAP + degrees_width(text)) / 2;
	thermometer(x, ICON_Y, d->temp_ok, d->temp_milli);
	print_degrees(text, x + THERMO_WIDTH + ICON_GAP, READING_BASELINE);

	/* whole percent: the sensor is accurate to about two */
	if (d->rh_ok) {
		snprintf(text, sizeof(text), "%d%%", (int)((CLAMP(d->rh_milli, 0, 100000) + 500) / 1000));
	} else {
		snprintf(text, sizeof(text), "--%%");
	}
	x = 3 * EPD_W / 4 - (DROPS_WIDTH + ICON_GAP + gfx_text_width(text)) / 2;
	gfx_bitmap(x, ICON_Y, DROPS_BITMAP, DROPS_WIDTH, DROPS_HEIGHT);
	gfx_cursor(x + DROPS_WIDTH + ICON_GAP, READING_BASELINE);
	gfx_print(text);
}

void ui_draw_clock(uint8_t *frame, const struct ui_clock *d)
{
	char text[12];
	int level = CLAMP(d->battery_level, 0, 100);

	gfx_target(frame);
	gfx_clear();

	snprintf(text, sizeof(text), "%d%%", level);
	gfx_font(&Roboto_Battery17px);
	right_aligned_centered(text, EPD_W - 62, STATUS_CENTER_Y);
	battery(EPD_W - 50, STATUS_CENTER_Y - 8, level);
	if (d->usb) {
		bolt(EPD_W - 50, STATUS_CENTER_Y - 8);
		gfx_bitmap(EPD_W - 150, STATUS_CENTER_Y - 9, USB_BADGE_BITMAP, USB_BADGE_WIDTH, USB_BADGE_HEIGHT);
	}
	if (d->bluetooth) {
		/* left of the USB badge, or where it would be */
		int right = d->usb ? EPD_W - 150 - 8 : EPD_W - 150 + USB_BADGE_WIDTH;

		gfx_bitmap(right - BLUETOOTH_WIDTH, STATUS_CENTER_Y - BLUETOOTH_HEIGHT / 2, BLUETOOTH_BITMAP,
			   BLUETOOTH_WIDTH, BLUETOOTH_HEIGHT);
	}

	draw_time(d->time, d->time_ok, d->clock12);
	gfx_font(&Roboto_Regular22pt7b);
	if (d->time_ok) {
		char date[24];
		int left, top, width, height;

		date_text(d->wday, d->day, d->mon, lang, false, date, sizeof(date));
		gfx_text_bounds(date, &left, &top, &width, &height);
		if (width > EPD_W - 2 * MARGIN) {
			/* wider than the rule under it ("Wednesday 28 May"): the weekday in three letters */
			date_text(d->wday, d->day, d->mon, lang, true, date, sizeof(date));
		}
		centered(date, DATE_BASELINE);
	} else {
		centered(T(T_NOT_SET), DATE_BASELINE);
	}

	gfx_hline(MARGIN, RULE_Y, EPD_W - 2 * MARGIN);
	draw_readings(d);
}

void ui_draw_labels(uint8_t *frame, enum ui_label btn0, enum ui_label btn1, enum ui_label btn2)
{
	static const int word[] = { [UI_LABEL_INFO] = T_INFO, [UI_LABEL_SETTINGS] = T_SETTINGS_BUTTON,
				    [UI_LABEL_GRAPHS] = T_GRAPHS, [UI_LABEL_OK] = T_OK, [UI_LABEL_DONE] = T_DONE,
				    [UI_LABEL_MANUAL] = T_MANUAL, [UI_LABEL_OFF] = T_OFF, [UI_LABEL_CANCEL] = T_CANCEL,
				    [UI_LABEL_DAY] = T_DAY, [UI_LABEL_WEEK] = T_WEEK, [UI_LABEL_TEMP] = T_TEMP_SHORT,
				    [UI_LABEL_RH] = T_RH_SHORT, [UI_LABEL_BATTERY] = T_BATTERY, [UI_LABEL_MONTH] = T_MONTH,
				    [UI_LABEL_YEAR] = T_YEAR };
	const enum ui_label label[3] = { btn0, btn1, btn2 };

	gfx_target(frame);
	gfx_ink(0);
	gfx_fill_rect(0, 0, EPD_W, TAB_H + 7);          /* the labels take the place of the status row */
	gfx_ink(1);
	for (int i = 0; i < 3; i++) {
		int cx = button_x[i];

		if (label[i] == UI_LABEL_NONE) {
			continue;
		}
		const char *text = label[i] == UI_LABEL_PLUS || label[i] == UI_LABEL_MINUS ? NULL : T(word[label[i]]);
		int w = TAB_W;

		if (text != NULL) {
			gfx_font(&Roboto_Regular9pt_ro);
			w = CLAMP(gfx_text_width(text) + 12, TAB_W, 69);   /* neighbouring buttons are 71 px apart */
		}
		/* a tab hanging from the top edge: the upper corners are off the screen */
		gfx_fill_round_rect(cx - w / 2, -8, w, TAB_H + 8, 7);
		gfx_ink(0);
		if (label[i] == UI_LABEL_PLUS || label[i] == UI_LABEL_MINUS) {
			gfx_fill_rect(cx - 7, 11, 15, 3);
			if (label[i] == UI_LABEL_PLUS) {
				gfx_fill_rect(cx - 1, 5, 3, 15);
			}
		} else {
			centered_at(text, cx, 18);
		}
		gfx_ink(1);
	}
}

/* ---------------------------------------------------------------- details */

static void title(int text, int baseline)
{
	gfx_font(&Roboto_Regular22pt7b);
	centered(T(text), baseline);
	gfx_hline(MARGIN, baseline + 14, EPD_W - 2 * MARGIN);
}

static void caption(int text, int baseline)
{
	gfx_font(&Roboto_Regular9pt_ro);
	gfx_cursor(MARGIN, baseline);
	gfx_print(T(text));
	gfx_font(&Roboto_Regular17pt_ro);
}

static void value(const char *text, int baseline)
{
	gfx_cursor(EPD_W - MARGIN - gfx_text_width(text), baseline);
	gfx_print(text);
}

void ui_draw_details(uint8_t *frame, const struct ui_details *d)
{
	char text[24], low[8], high[8];

	gfx_target(frame);
	gfx_clear();
	title(T_DETAILS, 76);

	caption(T_BATTERY, 124);
	if (d->battery_ok) {
		snprintf(text, sizeof(text), "%d.%02d V   %d%%", (int)(d->battery_mv / 1000),
			 (int)(d->battery_mv % 1000) / 10, CLAMP(d->battery_level, 0, 100));
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 124);
	if (d->charger != UI_CHARGER_UNKNOWN) {
		gfx_font(&Roboto_Regular9pt_ro);        /* the solar charger, small, under the battery */
		value(T(d->charger == UI_CHARGER_CHARGING ? T_CHARGER_CHARGING :
			d->charger == UI_CHARGER_FULL ? T_CHARGER_FULL : T_CHARGER_DISCONNECTED), 146);
		gfx_font(&Roboto_Regular17pt_ro);
	}

	caption(T_TEMP_TODAY, 180);
	if (d->range_ok) {
		format_tenths(d->temp_min_milli, low, sizeof(low));
		format_tenths(d->temp_max_milli, high, sizeof(high));
		snprintf(text, sizeof(text), "%s ... %s", low, high);
		print_degrees(text, EPD_W - MARGIN - degrees_width(text), 180);
	} else {
		value("--", 180);
	}

	caption(T_RH_TODAY, 216);
	if (d->range_ok) {
		snprintf(text, sizeof(text), "%d ... %d%%", d->rh_min, d->rh_max);
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 216);

	caption(T_FIRMWARE, 252);
	value(d->version, 252);
	gfx_font(&Roboto_Regular9pt_ro);        /* the build date, small, under the version */
	snprintf(text, sizeof(text), "%d %s %d", d->build_day, month_name(d->build_mon, lang), d->build_year);
	value(text, 278);
}

/* ---------------------------------------------------------------- settings */

/* One value; the one the buttons change is shown white on black. Returns where it ends. */
static int field(const char *text, int x, int baseline, bool active)
{
	int w = gfx_text_width(text);

	if (active) {
		gfx_fill_round_rect(x - 6, baseline - 30, w + 12, 39, 6);       /* 17 pt: fits between rows 38 px apart */
		gfx_ink(0);
	}
	gfx_cursor(x, baseline);
	gfx_print(text);
	gfx_ink(1);
	return x + w;
}

void ui_draw_settings(uint8_t *frame, const struct ui_settings *s)
{
	/* Five rows in the 17 pt of the details page, so that the title and the hint stay */
	enum { TITLE = 68, ROW_TIME = 115, ROW_DATE = 153, ROW_ZONE = 191, ROW_LANG = 229, ROW_BT = 267, HINT = 293 };
	const int x0 = 118;
	char text[12];
	int x;

	gfx_target(frame);
	gfx_clear();
	title(T_SETTINGS, TITLE);

	caption(T_TIME, ROW_TIME);              /* each caption leaves the 17 pt font set for the values */
	if (s->clock12) {
		snprintf(text, sizeof(text), "%d", s->hour % 12 == 0 ? 12 : s->hour % 12);
	} else {
		snprintf(text, sizeof(text), "%02d", s->hour);
	}
	x = field(text, x0, ROW_TIME, s->active == UI_SET_HOUR);
	x = field(":", x + 6, ROW_TIME, false);
	snprintf(text, sizeof(text), "%02d", s->min);
	x = field(text, x + 6, ROW_TIME, s->active == UI_SET_MINUTE);
	if (s->clock12) {
		x = field(s->hour < 12 ? "am" : "pm", x + 8, ROW_TIME, false);
	}
	field(s->clock12 ? "12 h" : "24 h", x + 24, ROW_TIME, s->active == UI_SET_FORMAT);

	caption(T_DATE, ROW_DATE);
	snprintf(text, sizeof(text), "%d", s->day);
	x = field(text, x0, ROW_DATE, s->active == UI_SET_DAY);
	x = field(month_name(s->mon, lang), x + 14, ROW_DATE, s->active == UI_SET_MONTH);
	snprintf(text, sizeof(text), "%d", s->year);
	field(text, x + 14, ROW_DATE, s->active == UI_SET_YEAR);

	caption(T_ZONE, ROW_ZONE);
	if (s->zone == 0) {
		snprintf(text, sizeof(text), "UTC");
	} else {
		snprintf(text, sizeof(text), "UTC%+d", s->zone);
	}
	x = field(text, x0, ROW_ZONE, s->active == UI_SET_ZONE);
	if (s->dst_rule != DST_NONE) {
		gfx_font(&Roboto_Regular9pt_ro);
		gfx_cursor(x + 14, ROW_ZONE);
		gfx_print(T(T_WINTER));
	}

	caption(T_LANGUAGE, ROW_LANG);
	field(ro(language_name[s->lang == LANG_EN ? LANG_EN : LANG_RO]), x0, ROW_LANG, s->active == UI_SET_LANG);

	caption(T_BLUETOOTH, ROW_BT);
	field(ro(T(s->bthome ? T_SWITCHED_ON : T_SWITCHED_OFF)), x0, ROW_BT, s->active == UI_SET_BTHOME);

	gfx_font(&Roboto_Regular9pt_ro);
	centered(T(s->active == UI_SET_COUNT - 1 ? T_HINT_SAVE : T_HINT_NEXT), HINT);
}

/* ---------------------------------------------------------------- battery empty */

void ui_draw_battery_empty(uint8_t *frame, const char *since)
{
	const int x = 119, y = 44;
	char text[40];

	gfx_target(frame);
	gfx_clear();
	gfx_fill_round_rect(x + 146, y + 22, 16, 28, 5);                /* terminal */
	gfx_fill_round_rect(x, y, 150, 72, 11);                         /* body, 6 px wall */
	gfx_ink(0);
	gfx_fill_round_rect(x + 6, y + 6, 138, 60, 6);
	gfx_ink(1);
	gfx_fill_round_rect(x + 13, y + 13, 12, 46, 3);                 /* what is left */

	gfx_font(&Roboto_Regular22pt7b);
	centered(T(T_EMPTY), 174);
	gfx_font(&Roboto_Regular9pt_ro);
	centered(T(T_EMPTY_HINT_1), 208);
	centered(T(T_EMPTY_HINT_2), 230);
	if (since != NULL) {
		snprintf(text, sizeof(text), "%s %s", T(T_STOPPED_AT), since);
		centered(text, 276);
	}
}

/* ---------------------------------------------------------------- phone setup */

#define QR_VERSION_MAX 6                /* 41 x 41 modules: up to 106 bytes of address at level M */

void ui_draw_setup(uint8_t *frame, const char *url, const char *code, const char *site)
{
	static uint8_t qr[qrcodegen_BUFFER_LEN_FOR_VERSION(QR_VERSION_MAX)];
	static uint8_t work[qrcodegen_BUFFER_LEN_FOR_VERSION(QR_VERSION_MAX)];
	const int area_x = 8, area_y = 40, area = 216;   /* left of the text, below the labels */
	const int text_x = 230;                          /* the text lines are at most 150 px wide */

	gfx_target(frame);
	gfx_clear();
	if (qrcodegen_encodeText(url, work, qr, qrcodegen_Ecc_MEDIUM, 1, QR_VERSION_MAX, qrcodegen_Mask_AUTO, true)) {
		int n = qrcodegen_getSize(qr);
		int m = area / n;               /* whole pixels per module: phones read sharp edges best */
		int x0 = area_x + (area - n * m) / 2, y0 = area_y + (area - n * m) / 2;

		for (int y = 0; y < n; y++) {
			for (int x = 0; x < n; x++) {
				if (qrcodegen_getModule(qr, x, y)) {
					gfx_fill_rect(x0 + x * m, y0 + y * m, m, m);
				}
			}
		}
	}

	gfx_font(&Roboto_Regular9pt_ro);
	static const int lines[] = { T_SETUP_1, T_SETUP_2, T_SETUP_3 };
	for (size_t i = 0; i < ARRAY_SIZE(lines); i++) {
		gfx_cursor(text_x, 70 + 22 * (int)i);
		gfx_print(T(lines[i]));
	}
	gfx_cursor(text_x, 150);
	gfx_print(T(T_CODE));
	gfx_font(&Roboto_Regular22pt7b);
	gfx_cursor(text_x, 186);
	gfx_print(code);

	gfx_font(&Roboto_Regular9pt_ro);
	static const int no_phone[] = { T_NO_PHONE_1, T_NO_PHONE_2, T_NO_PHONE_3 };
	for (size_t i = 0; i < ARRAY_SIZE(no_phone); i++) {
		gfx_cursor(text_x, 218 + 20 * (int)i);
		gfx_print(T(no_phone[i]));
	}
	centered(site, 288);
}

/* ---------------------------------------------------------------- ship mode */

/* The power symbol: a ring open at the top, a bar through the gap */
static void power_icon(int cx, int cy)
{
	gfx_fill_circle(cx, cy, 27);
	gfx_ink(0);
	gfx_fill_circle(cx, cy, 21);
	gfx_fill_rect(cx - 10, cy - 28, 21, 18);
	gfx_ink(1);
	gfx_fill_round_rect(cx - 3, cy - 33, 7, 31, 3);
}

void ui_draw_off(uint8_t *frame, enum ui_off kind)
{
	gfx_target(frame);
	gfx_clear();
	power_icon(EPD_W / 2, 98);
	gfx_font(&Roboto_Regular22pt7b);
	centered(kind == UI_OFF_FACTORY ? "Solar E-Ink" : T(kind == UI_OFF_CONFIRM ? T_OFF_QUESTION : T_OFF_TITLE), 180);
	gfx_font(&Roboto_Regular9pt_ro);
	if (kind == UI_OFF_FACTORY) {
		centered(T(T_OFF_HINT_1), 218);
		centered(T(T_OFF_HINT_2), 240);
		centered(T(T_WELCOME_HINT), 272);
	} else {
		centered(T(T_OFF_KEEPS), 218);
		centered(T(T_OFF_HINT_1), 250);
		centered(T(T_OFF_HINT_2), 272);
	}
}

/* ---------------------------------------------------------------- graphs */

#define GRAPH_RIGHT     (EPD_W - 2)     /* the plot area: to the right edge (the line is two pixels wide), */
#define SCALE_GAP       5               /*   from just right of the scale's widest number */
#define GRAPH_TOP       84
#define GRAPH_BOTTOM    266
#define GRAPH_TITLE     64              /* baselines: the title, the two lines right of it, the times; */
#define GRAPH_SPAN      49              /*   the button labels take the rows above 34 */
#define GRAPH_RANGE     69
#define GRAPH_TIME      290

static void dotted_hline(int x0, int x1, int y)
{
	for (int x = x0; x <= x1; x += 3) {
		gfx_pixel(x, y);
	}
}

static void dotted_vline(int x, int y0, int y1)
{
	for (int y = y0; y <= y1; y += 3) {
		gfx_pixel(x, y);
	}
}

/* Every other pixel of every other row: a light gray */
static void shade(int x0, int y0, int x1, int y1)
{
	for (int y = y0 + (y0 & 1); y <= y1; y += 2) {
		for (int x = x0 + (x0 & 1); x <= x1; x += 2) {
			gfx_pixel(x, y);
		}
	}
}

/* A line two pixels wide */
static void thick_line(int x0, int y0, int x1, int y1)
{
	for (int dx = 0; dx < 2; dx++) {
		for (int dy = 0; dy < 2; dy++) {
			gfx_line(x0 + dx, y0 + dy, x1 + dx, y1 + dy);
		}
	}
}

/* The reading a graph shows; false where the entry has none */
static bool graph_value(int kind, const struct history_entry *e, int32_t *v)
{
	switch (kind) {
	case UI_GRAPH_TEMP:
		*v = e->temp_c10;
		return e->temp_c10 != HISTORY_NO_TEMP;
	case UI_GRAPH_RH:
		*v = e->rh_c10;
		return e->rh_c10 >= 0;
	default:
		*v = e->mv;
		return e->mv > 0;
	}
}

static int32_t floor_div(int32_t a, int32_t b)
{
	return a >= 0 ? a / b : -((-a + b - 1) / b);
}

/* A value in the graph's unit: tenths of a degree or percent, or millivolts */
static void graph_text(int kind, int32_t v, bool fine, char *text, size_t size)
{
	if (kind == UI_GRAPH_BATTERY) {
		int32_t r = fine ? (v + 5) / 10 : (v + 50) / 100;       /* hundredths or tenths of a volt */

		snprintf(text, size, fine ? "%d.%02d" : "%d.%d", (int)(r / (fine ? 100 : 10)), (int)(r % (fine ? 100 : 10)));
	} else if (fine) {
		format_tenths(v * 100, text, size);
	} else {
		snprintf(text, size, "%d", (int)(v / 10));
	}
}

/* The unit after a number in the 9 pt font: a small degree ring and C, %, or V. Returns the width;
 * draws only if draw is set.
 */
static int unit_after(int kind, int x, int baseline, bool draw)
{
	const char *unit = kind == UI_GRAPH_TEMP ? "C" : kind == UI_GRAPH_RH ? "%" : " V";
	int ring = kind == UI_GRAPH_TEMP ? 7 : 0;

	if (draw) {
		if (ring) {
			gfx_circle(x + 3, baseline - 11, 2);
		}
		gfx_cursor(x + ring, baseline);
		gfx_print(unit);
	}
	return ring + gfx_text_width(unit);
}

/* text and its unit, right-aligned at `right` */
static void value_with_unit(int kind, const char *text, int right, int baseline)
{
	int x = right - gfx_text_width(text) - unit_after(kind, 0, 0, false);

	gfx_cursor(x, baseline);
	gfx_print(text);
	unit_after(kind, gfx_cursor_x(), baseline, true);
}

static int graph_left;          /* left edge of the plot area, right of the scale */

static int graph_x(const struct ui_graph *g, uint32_t t)
{
	uint32_t t0 = g->now - g->span_s;

	return graph_left + (int)((uint64_t)(t - t0) * (GRAPH_RIGHT - graph_left) / g->span_s);
}

enum span { SPAN_DAY, SPAN_WEEK, SPAN_MONTH, SPAN_YEAR };

static enum span span_of(const struct ui_graph *g)
{
	return g->span_s <= 2 * 86400U ? SPAN_DAY : g->span_s <= UI_GRAPH_HOURLY_S ? SPAN_WEEK :
	       g->span_s <= 60 * 86400U ? SPAN_MONTH : SPAN_YEAR;
}

/* Under the graph: local hours (every six) over a day, weekdays over a week, the date of each Monday over
 * 30 days, every other month over a year (January, March ...: a month is narrower than its name); with
 * `lines`, a dotted line up from each six hours, midnight, Monday or first of the month
 */
static void time_axis(const struct ui_graph *g, bool lines)
{
	uint32_t t0 = g->now - g->span_s;
	enum span span = span_of(g);
	int prev_x = graph_left, prev = -1;
	char text[12];

	gfx_font(&Roboto_Regular9pt_ro);
	for (uint32_t t = (t0 / 3600U + 1) * 3600U; ; t += 3600U) {
		bool end = t > g->now;
		struct civil lt;
		int x = end ? GRAPH_RIGHT : graph_x(g, t);

		local_from_utc(end ? g->now : t, g->tz_std_hours, g->dst_rule, &lt);
		if ((span == SPAN_DAY && !end && lt.hour % 6 == 0) || (span == SPAN_MONTH && !end && lt.hour == 0 && lt.wday == 1)) {
			int w;

			if (span == SPAN_DAY) {
				snprintf(text, sizeof(text), "%02d:00", lt.hour);
			} else {
				snprintf(text, sizeof(text), "%d %s", lt.day, month_name(lt.mon, lang));
			}
			w = gfx_text_width(text);
			if (lines) {
				dotted_vline(x, GRAPH_TOP, GRAPH_BOTTOM);
			}
			if (x - w / 2 >= 1 && x + w / 2 <= EPD_W - 2) {
				centered_at(text, x, GRAPH_TIME);
			}
		}
		if ((span == SPAN_WEEK && (end || lt.hour == 0)) || (span == SPAN_YEAR && (end || (lt.hour == 0 && lt.day == 1)))) {
			/* the day or month that ends here, written between its starts if there is room */
			int which = span == SPAN_WEEK ? (end ? lt.wday : (lt.wday + 6) % 7) : (end ? lt.mon : (lt.mon + 10) % 12 + 1);
			const char *name = span == SPAN_WEEK ? weekday_name(which, lang, true) : month_name(which, lang);

			int w = gfx_text_width(name), cx = (prev_x + x) / 2;

			if (span == SPAN_WEEK && x - prev_x >= w + 6 && which != prev) {
				centered_at(name, cx, GRAPH_TIME);
			}
			if (span == SPAN_YEAR && which % 2 == 1 && x - prev_x >= 12 && cx - w / 2 >= 1 && cx + w / 2 <= EPD_W - 2) {
				centered_at(name, cx, GRAPH_TIME);
			}
			if (!end && lines) {
				dotted_vline(x, GRAPH_TOP, GRAPH_BOTTOM);
			}
			prev_x = x;
			prev = which;
		}
		if (end) {
			break;
		}
	}
}

/* A scale number with its unit: whole degrees, whole percent, or volts */
static void scale_text(int kind, int32_t tick, int32_t step, char *text, size_t size)
{
	graph_text(kind, tick, kind == UI_GRAPH_BATTERY && step < 100, text, size);
	if (kind == UI_GRAPH_RH) {
		strcat(text, "%");
	}
}

static int scale_width(int kind, const char *text)
{
	return gfx_text_width(text) + (kind == UI_GRAPH_TEMP ? 7 : 0);         /* the degree ring */
}

/* An hour's reading for a graph, with its lowest and highest; false where the hour has none */
static bool hour_value(int kind, const struct archive_hour *h, int32_t *v, int32_t *low, int32_t *high)
{
	bool ok;

	switch (kind) {
	case UI_GRAPH_TEMP:
		*v = h->temp_c10, *low = h->temp_min_c10, *high = h->temp_max_c10;
		ok = h->temp_c10 != HISTORY_NO_TEMP;
		break;
	case UI_GRAPH_RH:
		*v = h->rh_c10, *low = h->rh_min_c10, *high = h->rh_max_c10;
		ok = h->rh_c10 >= 0;
		break;
	default:
		*v = *low = *high = h->mv;
		ok = h->mv > 0;
	}
	*low = MIN(*low, *v);
	*high = MAX(*high, *v);
	return ok;
}

/* The first hour of the archive at or after t0 (its hours are in order) */
static int first_hour(const struct ui_graph *g, uint32_t t0)
{
	struct archive_hour h;
	int lo = 0, hi = g->hours;

	while (lo < hi) {
		int mid = lo + (hi - lo) / 2;

		if (!g->hour(mid, &h) || h.t < t0) {
			lo = mid + 1;
		} else {
			hi = mid;
		}
	}
	return lo;
}

/* Gray, every other pixel, from y0 down to y1 in column x */
static void band(int x, int y0, int y1)
{
	for (int y = y0; y <= y1; y++) {
		if ((x + y) & 1) {
			gfx_pixel(x, y);
		}
	}
}

static int32_t rounded_div(int32_t a, int32_t b)
{
	return a >= 0 ? (a + b / 2) / b : -((-a + b / 2) / b);
}

void ui_draw_graph(uint8_t *frame, const struct ui_graph *g)
{
	static const int titles[UI_GRAPH_COUNT] = { T_TEMPERATURE, T_HUMIDITY, T_BATTERY };
	/* scale steps that may be used, smallest first: tenths of a degree or percent, millivolts */
	static const int32_t steps[UI_GRAPH_COUNT][5] = {
		{ 10, 20, 50, 100, 200 }, { 10, 20, 50, 100, 200 }, { 50, 100, 200, 500, 1000 },
	};
	static const int span_titles[] = { T_LAST_DAY, T_LAST_WEEK, T_LAST_MONTH, T_LAST_YEAR };
	int kind = CLAMP(g->kind, 0, UI_GRAPH_COUNT - 1);
	uint32_t t0 = g->now - g->span_s;
	int32_t vmin = INT32_MAX, vmax = INT32_MIN, v, hlow, hhigh;
	bool hourly = g->span_s > UI_GRAPH_HOURLY_S && g->hour;
	int first = g->n;               /* the first entry inside the graph */
	int hfirst = hourly ? first_hour(g, t0) : 0;    /* the first hour */
	struct archive_hour h;
	bool usb = false;
	char text[32], low[12], high[12];

	gfx_target(frame);
	gfx_clear();
	gfx_font(&Roboto_Regular17pt_ro);
	gfx_cursor(MARGIN, GRAPH_TITLE);
	gfx_print(T(titles[kind]));
	int title_end = gfx_cursor_x();

	for (int i = g->n - 1; !hourly && i >= 0 && g->e[i].t >= t0; i--) {
		first = i;
		if (g->e[i].t <= g->now && graph_value(kind, &g->e[i], &v)) {
			vmin = MIN(vmin, v);
			vmax = MAX(vmax, v);
			usb |= (g->e[i].flags & HISTORY_F_USB) != 0;
		}
	}
	for (int i = hfirst; hourly && i < g->hours; i++) {
		if (g->hour(i, &h) && h.t < g->now && hour_value(kind, &h, &v, &hlow, &hhigh)) {
			vmin = MIN(vmin, hlow);
			vmax = MAX(vmax, hhigh);
			usb |= (h.flags & HISTORY_F_USB) != 0;
		}
	}
	gfx_font(&Roboto_Regular9pt_ro);
	value(T(span_titles[span_of(g)]), GRAPH_SPAN);

	if (vmin > vmax) {
		graph_left = 0;
		time_axis(g, false);
		gfx_hline(graph_left, GRAPH_BOTTOM, GRAPH_RIGHT - graph_left + 1);
		gfx_font(&Roboto_Regular17pt_ro);
		centered_at(T(T_NO_DATA), (graph_left + GRAPH_RIGHT) / 2, (GRAPH_TOP + GRAPH_BOTTOM) / 2);
		gfx_font(&Roboto_Regular9pt_ro);
		centered_at(T(hourly ? T_NO_DATA_HINT_HOURLY : T_NO_DATA_HINT), (graph_left + GRAPH_RIGHT) / 2,
			    (GRAPH_TOP + GRAPH_BOTTOM) / 2 + 28);
		return;
	}

	/* lowest and highest reading in the graph */
	bool fine = kind != UI_GRAPH_RH;
	graph_text(kind, kind == UI_GRAPH_RH ? (vmin + 5) / 10 * 10 : vmin, fine, low, sizeof(low));
	graph_text(kind, kind == UI_GRAPH_RH ? (vmax + 5) / 10 * 10 : vmax, fine, high, sizeof(high));
	snprintf(text, sizeof(text), "%s ... %s", low, high);
	value_with_unit(kind, text, EPD_W - MARGIN, GRAPH_RANGE);

	/* the scale: the smallest step that spans the readings in at most four, and at least two */
	int32_t step = 0, lo = 0, hi = 0;

	for (size_t i = 0; i < ARRAY_SIZE(steps[0]); i++) {
		step = steps[kind][i];
		lo = floor_div(vmin, step) * step;
		hi = -floor_div(-vmax, step) * step;
		if ((hi - lo) / step <= 4) {
			break;
		}
	}
	if (hi == lo) {
		lo -= step;             /* one value all along: in the middle */
		hi += step;
	} else if (hi - lo == step) {
		if (hi - vmax < vmin - lo) {
			hi += step;     /* a step more on the side where the line comes closer to the edge */
		} else {
			lo -= step;
		}
	}
	int height = GRAPH_BOTTOM - GRAPH_TOP;
#define GRAPH_Y(val) (GRAPH_BOTTOM - (int)((int64_t)((val) - lo) * height / (hi - lo)))

	/* the scale stands left of the plot, which takes the rest of the width */
	int scale_w = 0;

	for (int32_t tick = lo; tick <= hi; tick += step) {
		scale_text(kind, tick, step, text, sizeof(text));
		scale_w = MAX(scale_w, scale_width(kind, text));
	}
	graph_left = scale_w + SCALE_GAP;
	for (int32_t tick = lo; tick <= hi; tick += step) {
		int y = GRAPH_Y(tick);

		scale_text(kind, tick, step, text, sizeof(text));
		gfx_cursor(scale_w - scale_width(kind, text), y + 6);
		gfx_print(text);
		if (kind == UI_GRAPH_TEMP) {
			gfx_circle(gfx_cursor_x() + 4, y - 4, 2);
		}
	}
	time_axis(g, true);

	/* USB power: shaded, and named after the title */
	if (kind == UI_GRAPH_BATTERY && usb) {
		for (int i = hfirst; hourly && i < g->hours; i++) {
			if (g->hour(i, &h) && (h.flags & HISTORY_F_USB) && h.t < g->now) {
				int x0 = graph_x(g, h.t);

				/* at least two pixels wide, or the gray may miss it */
				shade(x0, GRAPH_TOP, MAX(graph_x(g, MIN(h.t + ARCHIVE_HOUR_S, g->now)), x0 + 1), GRAPH_BOTTOM - 1);
			}
		}
		for (int i = first; !hourly && i < g->n; i++) {
			if ((g->e[i].flags & HISTORY_F_USB) && g->e[i].t <= g->now) {
				shade(graph_x(g, g->e[i].t), GRAPH_TOP, graph_x(g, MIN(g->e[i].t + HISTORY_INTERVAL_S, g->now)),
				      GRAPH_BOTTOM - 1);
			}
		}
		shade(title_end + 14, GRAPH_TITLE - 13, title_end + 27, GRAPH_TITLE);
		gfx_round_rect(title_end + 13, GRAPH_TITLE - 14, 16, 16, 2);
		gfx_cursor(title_end + 34, GRAPH_TITLE);
		gfx_print("USB");
	}

	for (int32_t tick = lo; tick <= hi; tick += step) {
		if (tick == lo) {
			gfx_hline(graph_left, GRAPH_Y(tick), GRAPH_RIGHT - graph_left + 1);
		} else {
			dotted_hline(graph_left, GRAPH_RIGHT, GRAPH_Y(tick));
		}
	}

	/* the readings, joined where they follow each other; a gap stays open */
	uint32_t gap = MAX(3 * (hourly ? ARCHIVE_HOUR_S : HISTORY_INTERVAL_S), 2 * g->span_s / (GRAPH_RIGHT - graph_left));
	bool joined = false;
	uint32_t pt = 0;
	int px = 0, py = 0;

	/* from the archive, its hours taken together by column of pixels (over 30 days) or by local day (over a
	 * year, where a column is about a day but not quite): a gray band from their lowest reading to the
	 * highest, and the line through their averages
	 */
	bool by_day = span_of(g) == SPAN_YEAR;
	int32_t key = -1, csum = 0, cmin = 0, cmax = 0;
	uint32_t cfirst = 0, clast = 0;
	int cn = 0;

	for (int i = hfirst; hourly && i <= g->hours; i++) {
		bool have = i < g->hours && g->hour(i, &h) && h.t < g->now && hour_value(kind, &h, &v, &hlow, &hhigh);
		int32_t k = -1;

		if (have && by_day) {
			struct civil lt;

			local_from_utc(h.t, g->tz_std_hours, g->dst_rule, &lt);
			k = (int32_t)(unix_from_civil(lt.year, lt.mon, lt.day, 0, 0, 0) / 86400U);
		} else if (have) {
			k = graph_x(g, h.t + ARCHIVE_HOUR_S / 2);
		}
		if (cn > 0 && k != key && (have || i == g->hours)) {
			int col = MIN(graph_x(g, cfirst + (clast + ARCHIVE_HOUR_S - cfirst) / 2), GRAPH_RIGHT);
			int y = GRAPH_Y(rounded_div(csum, cn));

			band(col, GRAPH_Y(cmax), GRAPH_Y(cmin));
			if (joined && cfirst - pt <= gap) {
				thick_line(px, py, col, y);
			} else {
				gfx_fill_rect(col, y, 2, 2);
			}
			joined = true;
			pt = clast;
			px = col;
			py = y;
			cn = 0;
		}
		if (!have) {
			continue;
		}
		if (cn == 0) {
			key = k;
			cmin = hlow;
			cmax = hhigh;
			csum = 0;
			cfirst = h.t;
		}
		cmin = MIN(cmin, hlow);
		cmax = MAX(cmax, hhigh);
		csum += v;
		clast = h.t;
		cn++;
	}

	for (int i = first; !hourly && i < g->n; i++) {
		const struct history_entry *e = &g->e[i];

		if (e->t > g->now || !graph_value(kind, e, &v)) {
			joined = false;
			continue;
		}
		int x = graph_x(g, e->t), y = GRAPH_Y(v);

		if (joined && e->t - pt <= gap) {
			thick_line(px, py, x, y);
		} else {
			gfx_fill_rect(x, y, 2, 2);
		}
		joined = true;
		pt = e->t;
		px = x;
		py = y;
	}
#undef GRAPH_Y
}

/* The charger (SPV1050) stops well below 4.2 V: its end of charge is 4.14 V nominal on its storage rail, the
 * battery sits behind its 7 ohm switch, and parts vary. Board #1 settles at 4.02-4.04 V when full (4 days in
 * the sun), so the percentage is of what the charger can store: 100 % from there, the curve scaled below it.
 */
#define BATTERY_FULL_MV 4030

int ui_battery_level(int32_t mv)
{
	/* 105 - 105 / (1 + (1.724 * (mv - 3000) / 1200) ^ 5.5), truncated, every 10 mV from 3000 to 4200 */
	static const uint8_t curve[] = {
	  0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,
	  0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   1,   1,
	  1,   1,   2,   2,   2,   3,   3,   4,   4,   5,   6,   6,   7,   8,   9,  10,
	 12,  13,  14,  16,  17,  19,  20,  22,  24,  26,  28,  30,  32,  34,  36,  38,
	 40,  42,  44,  47,  49,  51,  53,  55,  57,  59,  61,  63,  64,  66,  68,  70,
	 71,  73,  74,  76,  77,  78,  80,  81,  82,  83,  84,  85,  86,  87,  88,  88,
	 89,  90,  91,  91,  92,  92,  93,  94,  94,  95,  95,  95,  96,  96,  97,  97,
	 97,  98,  98,  98,  99,  99,  99,  99,  99
	};

	if (mv < 3000) {
		return 0;
	}
	if (mv >= BATTERY_FULL_MV) {
		return 100;
	}
	return (curve[(mv - 3000) / 10] * 200 / curve[(BATTERY_FULL_MV - 3000) / 10] + 1) / 2;    /* rounded */
}
