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

#include "Roboto_Regular8pt7b.h"
#include "Roboto_Regular9pt_ro.h"
#include "Roboto_Battery17px.h"
#include "Roboto_Regular17pt7b.h"
#include "Roboto_Regular22pt7b.h"
#include "roboto_regular78pt_digits.h"
#include "SensorIcons2.h"
#include "UsbBadge.h"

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

	gfx_font(&Roboto_Regular17pt7b);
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

	gfx_font(&Roboto_Regular8pt7b);
	if (d->radio_enabled) {
		if (d->radio_connected) {
			gfx_fill_circle(17, 18, 3);
		} else {
			gfx_circle(17, 18, 3);
			gfx_line(14, 21, 20, 15);
		}
		gfx_cursor(26, 22);
		gfx_print("BT");
	}

	snprintf(text, sizeof(text), "%d%%", level);
	gfx_font(&Roboto_Battery17px);
	right_aligned_centered(text, EPD_W - 62, STATUS_CENTER_Y);
	battery(EPD_W - 50, STATUS_CENTER_Y - 8, level);
	if (d->usb) {
		gfx_bitmap(EPD_W - 150, STATUS_CENTER_Y - 9, USB_BADGE_BITMAP, USB_BADGE_WIDTH, USB_BADGE_HEIGHT);
	}

	draw_time(d->time, d->time_ok);
	gfx_font(&Roboto_Regular22pt7b);
	centered(d->time_ok ? d->date : ro("Ora nu este setată"), DATE_BASELINE);

	gfx_hline(MARGIN, RULE_Y, EPD_W - 2 * MARGIN);
	draw_readings(d);
}

void ui_draw_labels(uint8_t *frame, const char *btn0, const char *btn1, const char *btn2)
{
	const char *const label[3] = { btn0, btn1, btn2 };

	gfx_target(frame);
	gfx_ink(0);
	gfx_fill_rect(0, 0, EPD_W, TAB_H + 7);          /* the labels take the place of the status row */
	gfx_ink(1);
	for (int i = 0; i < 3; i++) {
		int cx = button_x[i];

		if (label[i] == NULL) {
			continue;
		}
		/* a tab hanging from the top edge: the upper corners are off the screen */
		gfx_fill_round_rect(cx - TAB_W / 2, -8, TAB_W, TAB_H + 8, 7);
		gfx_ink(0);
		if (strcmp(label[i], "+") == 0 || strcmp(label[i], "-") == 0) {
			gfx_fill_rect(cx - 7, 11, 15, 3);
			if (label[i][0] == '+') {
				gfx_fill_rect(cx - 1, 5, 3, 15);
			}
		} else {
			gfx_font(&Roboto_Regular9pt_ro);
			centered_at(ro(label[i]), cx, 18);
		}
		gfx_ink(1);
	}
}

/* ---------------------------------------------------------------- details */

static void title(const char *utf8)
{
	gfx_font(&Roboto_Regular22pt7b);
	centered(ro(utf8), 76);
	gfx_hline(MARGIN, 90, EPD_W - 2 * MARGIN);
}

static void caption(const char *utf8, int baseline)
{
	gfx_font(&Roboto_Regular9pt_ro);
	gfx_cursor(MARGIN, baseline);
	gfx_print(ro(utf8));
	gfx_font(&Roboto_Regular17pt7b);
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
	title("Detalii");

	caption("Baterie", 130);
	if (d->battery_ok) {
		snprintf(text, sizeof(text), "%d.%02d V   %d%%", (int)(d->battery_mv / 1000),
			 (int)(d->battery_mv % 1000) / 10, CLAMP(d->battery_level, 0, 100));
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 130);

	caption("Temp. azi", 172);
	if (d->range_ok) {
		format_tenths(d->temp_min_milli, low, sizeof(low));
		format_tenths(d->temp_max_milli, high, sizeof(high));
		snprintf(text, sizeof(text), "%s ... %s", low, high);
		print_degrees(text, EPD_W - MARGIN - degrees_width(text), 172);
	} else {
		value("--", 172);
	}

	caption("Umid. azi", 214);
	if (d->range_ok) {
		snprintf(text, sizeof(text), "%d ... %d%%", d->rh_min, d->rh_max);
	} else {
		snprintf(text, sizeof(text), "--");
	}
	value(text, 214);

	caption("Firmware", 256);
	snprintf(text, sizeof(text), "%d %s %d", d->build_day, romanian_month(d->build_mon), d->build_year);
	value(text, 256);
}

/* ---------------------------------------------------------------- settings */

/* One value; the one the buttons change is shown white on black. Returns where it ends. */
static int field(const char *text, int x, int baseline, bool active)
{
	int w = gfx_text_width(text);

	if (active) {
		gfx_fill_round_rect(x - 6, baseline - 38, w + 12, 49, 6);
		gfx_ink(0);
	}
	gfx_cursor(x, baseline);
	gfx_print(text);
	gfx_ink(1);
	return x + w;
}

void ui_draw_settings(uint8_t *frame, const struct ui_settings *s)
{
	const int x0 = 118;
	char text[12];
	int x;

	gfx_target(frame);
	gfx_clear();
	title("Setări");

	caption("Ora", 138);
	gfx_font(&Roboto_Regular22pt7b);
	snprintf(text, sizeof(text), "%02d", s->hour);
	x = field(text, x0, 138, s->active == UI_SET_HOUR);
	x = field(":", x + 6, 138, false);
	snprintf(text, sizeof(text), "%02d", s->min);
	field(text, x + 6, 138, s->active == UI_SET_MINUTE);

	caption("Data", 190);
	gfx_font(&Roboto_Regular22pt7b);
	snprintf(text, sizeof(text), "%d", s->day);
	x = field(text, x0, 190, s->active == UI_SET_DAY);
	x = field(romanian_month(s->mon), x + 14, 190, s->active == UI_SET_MONTH);
	snprintf(text, sizeof(text), "%d", s->year);
	field(text, x + 14, 190, s->active == UI_SET_YEAR);

	caption("Fus orar", 242);
	gfx_font(&Roboto_Regular22pt7b);
	if (s->zone == 0) {
		snprintf(text, sizeof(text), "UTC");
	} else {
		snprintf(text, sizeof(text), "UTC%+d", s->zone);
	}
	x = field(text, x0, 242, s->active == UI_SET_ZONE);
	gfx_font(&Roboto_Regular9pt_ro);
	gfx_cursor(x + 14, 242);
	gfx_print(ro("iarna"));

	gfx_font(&Roboto_Regular9pt_ro);
	centered(ro(s->active == UI_SET_COUNT - 1 ? "OK salvează" : "OK trece la câmpul următor"), 284);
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
	centered(ro("Baterie descărcată"), 174);
	gfx_font(&Roboto_Regular9pt_ro);
	centered(ro("Puneți ceasul la lumină"), 208);
	centered(ro("sau conectați un cablu USB."), 230);
	if (since != NULL) {
		snprintf(text, sizeof(text), "Oprit la %s", since);
		centered(text, 276);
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
