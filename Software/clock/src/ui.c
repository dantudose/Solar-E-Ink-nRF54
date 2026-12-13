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
enum { T_NOT_SET, T_INFO, T_SETTINGS_BUTTON, T_CLEAN, T_OK, T_DONE,
       T_DETAILS, T_BATTERY, T_TEMP_TODAY, T_RH_TODAY, T_FIRMWARE,
       T_SETTINGS, T_TIME, T_DATE, T_ZONE, T_WINTER, T_LANGUAGE, T_HINT_NEXT, T_HINT_SAVE,
       T_EMPTY, T_EMPTY_HINT_1, T_EMPTY_HINT_2, T_STOPPED_AT,
       T_MANUAL, T_SETUP_1, T_SETUP_2, T_SETUP_3, T_CODE, T_NO_PHONE_1, T_NO_PHONE_2, T_NO_PHONE_3,
       T_OFF, T_CANCEL, T_OFF_QUESTION, T_OFF_TITLE, T_OFF_KEEPS, T_OFF_HINT_1, T_OFF_HINT_2, T_WELCOME_HINT,
       T_BLUETOOTH, T_SWITCHED_OFF, T_SWITCHED_ON, T_COUNT };

static const char *const texts[LANG_COUNT][T_COUNT] = {
	[LANG_RO] = {
		"Ora nu este setată", "Info", "Setări", "Curăță", "OK", "Gata",
		"Detalii", "Baterie", "Temp. azi", "Umid. azi", "Firmware",
		"Setări", "Ora", "Data", "Fus orar", "iarna", "Limba", "OK trece la câmpul următor", "Gata salvează",
		"Baterie descărcată", "Puneți ceasul la lumină", "sau conectați un cablu USB.", "Oprit la",
		"Manual", "Scanați codul cu", "telefonul, apoi", "apăsați Conectare.", "Cod", "Fără telefon:", "apăsați Manual", "pentru setare.",
		"Oprire", "Anulare", "Opriți ceasul?", "Ceas oprit", "Ora rămâne setată.", "Apăsați orice buton ca să", "porniți ceasul.",
		"Apoi setați-l cu telefonul.",
		"Bluetooth", "Oprit", "Pornit",
	},
	[LANG_EN] = {
		"Time is not set", "Info", "Setup", "Clean", "OK", "Done",
		"Details", "Battery", "Temp. today", "Humid. today", "Firmware",
		"Settings", "Time", "Date", "Time zone", "winter", "Language", "OK moves to the next field", "Done saves",
		"Battery empty", "Put the clock in the light", "or connect a USB cable.", "Stopped at",
		"Manual", "Scan the code with", "your phone, then", "tap Connect.", "Code", "No phone? Press", "Manual to set it", "by hand.",
		"Off", "Cancel", "Switch it off?", "Clock off", "It keeps the time.", "Press any button to", "switch it on.",
		"Then set it up with your phone.",
		"Bluetooth", "Off", "On",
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
static void draw_time(const char *time, bool ok)
{
	const GFXfont *f = &roboto_regular78pt_digits;
	const GFXglyph *zero = &f->glyph['0' - f->first], *colon = &f->glyph[':' - f->first];
	int x = (EPD_W - 4 * zero->xAdvance - colon->xAdvance) / 2;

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
		gfx_bitmap(EPD_W - 150, STATUS_CENTER_Y - 9, USB_BADGE_BITMAP, USB_BADGE_WIDTH, USB_BADGE_HEIGHT);
	}
	if (d->bluetooth) {
		/* left of the USB badge, or where it would be */
		int right = d->usb ? EPD_W - 150 - 8 : EPD_W - 150 + USB_BADGE_WIDTH;

		gfx_bitmap(right - BLUETOOTH_WIDTH, STATUS_CENTER_Y - BLUETOOTH_HEIGHT / 2, BLUETOOTH_BITMAP,
			   BLUETOOTH_WIDTH, BLUETOOTH_HEIGHT);
	}

	draw_time(d->time, d->time_ok);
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
				    [UI_LABEL_CLEAN] = T_CLEAN, [UI_LABEL_OK] = T_OK, [UI_LABEL_DONE] = T_DONE,
				    [UI_LABEL_MANUAL] = T_MANUAL, [UI_LABEL_OFF] = T_OFF, [UI_LABEL_CANCEL] = T_CANCEL };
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

	caption(T_BATTERY, 130);
	if (d->battery_ok) {
		snprintf(text, sizeof(text), "%d.%02d V   %d%%", (int)(d->battery_mv / 1000),
			 (int)(d->battery_mv % 1000) / 10, CLAMP(d->battery_level, 0, 100));
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 130);

	caption(T_TEMP_TODAY, 172);
	if (d->range_ok) {
		format_tenths(d->temp_min_milli, low, sizeof(low));
		format_tenths(d->temp_max_milli, high, sizeof(high));
		snprintf(text, sizeof(text), "%s ... %s", low, high);
		print_degrees(text, EPD_W - MARGIN - degrees_width(text), 172);
	} else {
		value("--", 172);
	}

	caption(T_RH_TODAY, 214);
	if (d->range_ok) {
		snprintf(text, sizeof(text), "%d ... %d%%", d->rh_min, d->rh_max);
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 214);

	caption(T_FIRMWARE, 256);
	snprintf(text, sizeof(text), "%d %s %d", d->build_day, month_name(d->build_mon, lang), d->build_year);
	value(text, 256);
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
	snprintf(text, sizeof(text), "%02d", s->hour);
	x = field(text, x0, ROW_TIME, s->active == UI_SET_HOUR);
	x = field(":", x + 6, ROW_TIME, false);
	snprintf(text, sizeof(text), "%02d", s->min);
	field(text, x + 6, ROW_TIME, s->active == UI_SET_MINUTE);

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
	if (mv > 4200) {
		return 100;
	}
	return curve[(mv - 3000) / 10];
}
