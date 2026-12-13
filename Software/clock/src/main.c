/*
 * Solar E-Ink v2 clock firmware.
 *
 * On battery the RTC wakes the board at every minute rollover: before powering down, the firmware
 * arms a minute alarm, whose interrupt reaches the TPL5111's manual-wake input. The TPL5111's own
 * one-minute timer stays as the fallback; a wake that lands just before a minute waits for it.
 *
 * On battery every wake is a cold boot (the TPL5111 switches the 3.3 V rail): read the clock, the
 * sensor and the battery, draw the screen, bring the panel from the frame stored in the FRAM to the
 * new one with a differential (partial) refresh, store the new frame, power down. If the screen
 * would not change, the panel is not touched at all. A full refresh is used only when the stored
 * frame cannot be trusted, after a firmware change, after the button menus, and every
 * FULL_REFRESH_EVERY partial updates to clear ghosting.
 *
 * The three buttons (in the case's top wall, above the screen) also wake the board. The first press
 * only shows what each button does: labels on the screen under the buttons. They go away again when
 * no button has been pressed for a while. From there: a details page, the settings (time, date,
 * winter timezone, language: Romanian or English) and a full refresh. While the buttons are in use the
 * board stays on.
 *
 * Two states stop the clock from showing a time that looks right and is not:
 *  - the RTC has lost power since it was set: the face shows "--:--" until the time is set, with the
 *    buttons or over USB;
 *  - the battery is nearly empty: a "battery empty" screen is drawn once and the board then only
 *    checks the voltage at each wake, until it has recovered or USB power arrives.
 *
 * On USB the rail stays on: the screen follows the minute, and a small console is available
 * (T<unix seconds> sets the clock, f forces a full refresh, s prints the statistics; for bench work
 * m0..m4 selects how a partial refresh ends, h<ms> the pause before its discharge cycle, d<n> that
 * cycle's scan rate, e<ms> the wait before power-down, x runs six partial updates in a row,
 * k0..k2 acts as a press of that button, n shows the face as with an unset clock, E shows the
 * battery-empty screen until the next minute, and q switches the console output off and on again, so
 * the code runs as it does on battery).
 *
 * The radio is not used: Bluetooth is not part of this build.
 */
#include <string.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/util.h>

#include "board.h"
#include "epd.h"
#include "rtc.h"
#include "sht41.h"
#include "state.h"
#include "timeutil.h"
#include "ui.h"

#ifndef BUILD_UNIX_TIME
#error "BUILD_UNIX_TIME must come from CMakeLists.txt"
#endif

/* Partial updates between two full refreshes. A full refresh clears the ghosting that partial
 * updates leave behind, at about three times the panel time. Tune after looking at the panel.
 */
#define FULL_REFRESH_EVERY 30

/* On battery: below the first value the "battery empty" screen goes up and the minute updates stop;
 * they start again above the second. 3.30 V is where the gauge reads 1 %; the gap keeps a tired
 * cell from going back and forth.
 */
#define BATTERY_EMPTY_MV      3300
#define BATTERY_RECOVERED_MV  3450

/* How long the button labels, and each menu screen, stay without a press */
#define LABEL_TIMEOUT_MS      8000
#define DETAILS_TIMEOUT_MS    20000
#define SETTINGS_TIMEOUT_MS   30000
#define REPEAT_AFTER_MS       700       /* a held + or - keeps stepping after this */

static uint8_t frame_new[EPD_BYTES], frame_old[EPD_BYTES];
static struct ui_state st;
static bool verbose;            /* console output only while USB is present */
static bool quiet;              /* bench: no console output although USB is present, as on battery */
static uint32_t shown_minute;   /* UTC minute the screen was last drawn for */
static uint32_t demo_offset_s;  /* bench demo: added to the time that is drawn */
static bool pretend_unset;      /* bench: draw the face as with a clock that is not set */
static bool want_session;       /* a button was pressed: bring up the labels */

#define LOG(...) do { if (verbose) { printk(__VA_ARGS__); } } while (0)

/* ---------------------------------------------------------------- console (USB only) */

static const struct device *const console = DEVICE_DT_GET(DT_CHOSEN(zephyr_console));
static uint8_t rx_buf[64];
static volatile uint8_t rx_head, rx_tail;
static bool console_on;

static void uart_isr(const struct device *dev, void *user)
{
	uint8_t c;

	ARG_UNUSED(user);
	while (uart_irq_update(dev) && uart_irq_rx_ready(dev)) {
		if (uart_fifo_read(dev, &c, 1) == 1) {
			uint8_t next = (rx_head + 1) % sizeof(rx_buf);

			if (next != rx_tail) {
				rx_buf[rx_head] = c;
				rx_head = next;
			}
		}
	}
}

static void console_start(void)
{
	if (!console_on && device_is_ready(console)) {
		uart_irq_callback_set(console, uart_isr);
		uart_irq_rx_enable(console);
		console_on = true;
	}
}

static int console_getc(void)
{
	if (rx_tail == rx_head) {
		return -1;
	}
	uint8_t c = rx_buf[rx_tail];

	rx_tail = (rx_tail + 1) % sizeof(rx_buf);
	return c;
}

/* A complete line from the console, or NULL */
static const char *console_line(void)
{
	static char line[40];
	static size_t len;
	int c;

	while ((c = console_getc()) >= 0) {
		if (c != '\n' && c != '\r') {
			if (len < sizeof(line) - 1) {
				line[len++] = (char)c;
			}
			continue;
		}
		line[len] = '\0';
		len = 0;
		if (line[0] != '\0') {
			return line;
		}
	}
	return NULL;
}

/* k0 .. k2: as if that button had been pressed */
static bool console_button(const char *line)
{
	if (line[0] == 'k' && line[1] >= '0' && line[1] <= '2') {
		board_button_inject((uint8_t)BIT(line[1] - '0'));
		return true;
	}
	return false;
}

static void apply_panel_config(void)
{
	epd_partial_config(st.partial_mode, st.partial_hold_20ms * 20, st.discharge_frame_rate, st.settle_10ms * 10);
}

static void print_stats(void)
{
	bool fired = false, enabled = false, lost = false;
	int minute = -1;
	uint32_t utc = 0;

	rtc_alarm_state(&fired, &enabled, &minute);
	int err = rtc_get_unix(&utc, &lost);    /* before the printk: the order its arguments are evaluated in is not defined */

	printk(err == 0 ? "clock %u (UTC)%s, winter timezone UTC%+d, language %s\n" :
	       "clock does not answer (%u)%s, winter timezone UTC%+d, language %s\n", utc, lost ? ", not set" : "",
	       st.tz_std_hours, st.lang == LANG_EN ? "English" : "Romanian");
	printk("battery wakes by RTC alarm %u, waited for the minute %u; last battery wake started at second %u; "
	       "alarm %s for minute %d%s\n", st.n_alarm_wakes, st.n_waited, st.last_wake_second,
	       enabled ? "armed" : "off", minute, fired ? " (flag set)" : "");
	printk("wakes %u: %u full, %u partial, %u unchanged; last battery wake ran %u ms, last refresh %u ms; "
	       "%u partial since the last full; partial mode %u, pause %u ms, discharge rate %u, settle %u ms\n",
	       st.wakes, st.n_full, st.n_partial, st.n_skipped, st.last_awake_ms, st.last_busy_ms, st.partial_count,
	       st.partial_mode, st.partial_hold_20ms * 20, st.discharge_frame_rate, st.settle_10ms * 10);
}

/* ---------------------------------------------------------------- display */

enum present_mode {
	PRESENT_AUTO,           /* differential; the panel is not touched if the screen would not change */
	PRESENT_DRIVE,          /* differential even if nothing changes: it ends with the discharge a power cut needs */
	PRESENT_FULL,           /* full refresh */
};

static bool have_panel;         /* frame_old is what the panel shows */
static bool fram_stale;         /* ... and the FRAM still holds an older frame */
static bool must_drive;         /* the last update was a menu update: no discharge has been done */

static void panel_load(void)
{
	have_panel = (st.flags & STATE_F_VALID) && !(st.flags & STATE_F_PENDING) &&
		     state_frame_load(frame_old) == 0 && state_frame_crc(frame_old) == st.frame_crc;
	fram_stale = must_drive = false;
}

/* Bring the panel to frame_new and leave it ready for a power cut.
 * Returns the panel's busy time in ms, 0 if nothing was done, or an error.
 */
static int present(enum present_mode mode)
{
	if (have_panel && mode == PRESENT_AUTO && !must_drive && memcmp(frame_old, frame_new, EPD_BYTES) == 0) {
		st.n_skipped++;
		return 0;
	}
	bool full = mode == PRESENT_FULL || !have_panel || st.partial_count >= FULL_REFRESH_EVERY;

	/* If anything goes wrong from here to the commit below, the next update is a full refresh */
	st.flags |= STATE_F_PENDING;
	state_save(&st);

	int busy = epd_show(frame_old, frame_new, full);

	if (busy < 0) {
		LOG("display error %d\n", busy);
		have_panel = false;
		return busy;
	}
	if (state_frame_save(frame_new, (have_panel && !fram_stale) ? frame_old : NULL) == 0) {
		st.flags = STATE_F_VALID;
		st.frame_crc = state_frame_crc(frame_new);
		fram_stale = false;
	}
	memcpy(frame_old, frame_new, EPD_BYTES);
	have_panel = true;
	must_drive = false;
	st.partial_count = full ? 0 : st.partial_count + 1;
	if (full) {
		st.n_full++;
	} else {
		st.n_partial++;
	}
	st.last_busy_ms = (uint16_t)MIN(busy, 65535);
	state_save(&st);
	LOG("%s refresh, panel busy %d ms\n", full ? "full" : "partial", busy);
	return busy;
}

/* The same for the button menus, where the board stays on: quick, nothing stored, and the panel is
 * not left ready for a power cut. present() has to follow before the power goes.
 */
static int present_fast(void)
{
	if (!have_panel) {
		return present(PRESENT_FULL);
	}
	if (memcmp(frame_old, frame_new, EPD_BYTES) == 0) {
		return 0;
	}
	if (!(st.flags & STATE_F_PENDING)) {
		st.flags |= STATE_F_PENDING;    /* a power loss from here on: start from a full refresh */
		state_save(&st);
	}
	int busy = epd_show_fast(frame_old, frame_new);

	if (busy < 0) {
		LOG("display error %d\n", busy);
		have_panel = false;
		return busy;
	}
	memcpy(frame_old, frame_new, EPD_BYTES);
	fram_stale = must_drive = true;
	st.partial_count++;
	st.n_partial++;
	LOG("menu refresh, panel busy %d ms\n", busy);
	return busy;
}

/* ---------------------------------------------------------------- what the screens show */

static struct {
	uint32_t utc;
	bool time_ok;           /* the RTC answers and has not lost power since it was set */
	struct civil lt;
	bool sensor_ok;
	int32_t temp_milli, rh_milli;
	bool mv_ok;
	int32_t mv;
	bool usb;
} in;

static int32_t tenths(int32_t milli)
{
	return milli >= 0 ? (milli + 50) / 100 : -((-milli + 50) / 100);
}

static void read_inputs(void)
{
	bool lost = false;

	if (rtc_get_unix(&in.utc, &lost)) {
		in.utc = BUILD_UNIX_TIME;
		lost = true;
	}
	in.time_ok = !lost && !pretend_unset;
	local_from_utc(in.utc + demo_offset_s, st.tz_std_hours, &in.lt);
	in.sensor_ok = sht41_measure(&in.temp_milli, &in.rh_milli) == 0;
	in.mv_ok = board_vbat_mv(&in.mv) == 0;
	in.usb = board_usb_present();

	/* today's lowest and highest readings, for the details page */
	if (in.time_ok && in.sensor_ok && demo_offset_s == 0) {
		uint16_t day = (uint16_t)(unix_from_civil(in.lt.year, in.lt.mon, in.lt.day, 0, 0, 0) / 86400U);
		int16_t t = (int16_t)CLAMP(tenths(in.temp_milli), -400, 850);
		uint8_t rh = (uint8_t)((CLAMP(in.rh_milli, 0, 100000) + 500) / 1000);

		if (st.range_day != day) {
			st.range_day = day;
			st.temp_min_c10 = st.temp_max_c10 = t;
			st.rh_min = st.rh_max = rh;
		} else {
			st.temp_min_c10 = MIN(st.temp_min_c10, t);
			st.temp_max_c10 = MAX(st.temp_max_c10, t);
			st.rh_min = MIN(st.rh_min, rh);
			st.rh_max = MAX(st.rh_max, rh);
		}
	}
}

static void draw_face(void)
{
	struct ui_clock d = {
		.time_ok = in.time_ok,
		.temp_ok = in.sensor_ok, .temp_milli = in.temp_milli,
		.rh_ok = in.sensor_ok, .rh_milli = in.rh_milli,
		.battery_level = in.mv_ok ? ui_battery_level(in.mv) : 0,
		.usb = in.usb,
	};

	snprintk(d.time, sizeof(d.time), "%02d:%02d", in.lt.hour, in.lt.min);
	d.wday = in.lt.wday;
	d.day = in.lt.day;
	d.mon = in.lt.mon;
	ui_draw_clock(frame_new, &d);
}

static void draw_battery_empty(void)
{
	char since[8];

	snprintk(since, sizeof(since), "%02d:%02d", in.lt.hour, in.lt.min);
	ui_draw_battery_empty(frame_new, in.time_ok ? since : NULL);
}

/* The battery is nearly empty: say so on the screen, once, and stop updating. On battery this does
 * not return (the next wakes are handled at the top of main()); it returns if USB power arrives.
 */
static void battery_empty(void)
{
	LOG("battery %d mV: empty\n", (int)in.mv);
	draw_battery_empty();
	present(PRESENT_FULL);
	st.low_battery = 1;
	rtc_alarm_off();                        /* only the wake timer from here on */
	st.last_awake_ms = (uint16_t)MIN(k_uptime_get_32(), 65535U);
	state_save(&st);
	board_power_down();
	st.low_battery = 0;
}

static void show_clock(enum present_mode mode)
{
	read_inputs();
	if (!in.usb && in.mv_ok && in.mv < BATTERY_EMPTY_MV) {
		battery_empty();
		read_inputs();                  /* back: USB has arrived */
		mode = PRESENT_FULL;
	}
	draw_face();
	LOG("%02d:%02d%s  %d mC  %d m%%RH  battery %d mV (%d %%)%s\n", in.lt.hour, in.lt.min, in.time_ok ? "" : " (not set)",
	    (int)in.temp_milli, (int)in.rh_milli, (int)in.mv, in.mv_ok ? ui_battery_level(in.mv) : 0, in.usb ? "  USB" : "");
	present(mode);
	shown_minute = in.utc / 60;
}

/* ---------------------------------------------------------------- minute alignment (battery) */

#define NEAR_MINUTE_S 57        /* a wake at or after this second waits for the rollover */

/* Sleep until the RTC's minute changes (at most `limit_ms`) */
static void wait_for_rollover(uint32_t from_utc, int limit_ms)
{
	uint32_t utc = from_utc;
	bool lost;

	for (int waited = 0; waited < limit_ms && utc / 60 == from_utc / 60; waited += 50) {
		k_msleep(50);
		if (rtc_get_unix(&utc, &lost)) {
			return;
		}
	}
}

/* A wake that lands just before a minute (the wake timer ran a little short) waits for the minute,
 * so the board does not update twice.
 */
static void wait_if_near_minute(void)
{
	uint32_t utc;
	bool lost;

	if (rtc_get_unix(&utc, &lost) == 0 && utc % 60 >= NEAR_MINUTE_S) {
		st.n_waited++;
		wait_for_rollover(utc, 4000);
	}
}

/* Arm the RTC alarm for the next minute. Returns false if the minute has changed since the screen
 * was drawn (or is about to): the caller draws again first.
 */
static bool arm_next_minute(void)
{
	uint32_t utc;
	bool lost;

	if (rtc_get_unix(&utc, &lost)) {
		return true;                    /* no RTC: the wake timer alone decides */
	}
	if (utc / 60 != shown_minute) {
		return false;
	}
	if (utc % 60 >= 58) {
		wait_for_rollover(utc, 3000);
		return false;
	}
	rtc_alarm_arm_next_minute();
	return true;
}

/* ---------------------------------------------------------------- buttons */

enum screen { SCR_FACE, SCR_DETAILS, SCR_SETTINGS };

static void draw_screen(enum screen scr, const struct ui_settings *set)
{
	if (scr == SCR_FACE) {
		draw_face();
		ui_draw_labels(frame_new, UI_LABEL_INFO, UI_LABEL_SETTINGS, UI_LABEL_CLEAN);
	} else if (scr == SCR_DETAILS) {
		struct civil built;
		struct ui_details d = {
			.battery_ok = in.mv_ok, .battery_mv = in.mv,
			.battery_level = in.mv_ok ? ui_battery_level(in.mv) : 0,
			.range_ok = st.range_day != 0,
			.temp_min_milli = st.temp_min_c10 * 100, .temp_max_milli = st.temp_max_c10 * 100,
			.rh_min = st.rh_min, .rh_max = st.rh_max,
		};

		local_from_utc(BUILD_UNIX_TIME, st.tz_std_hours, &built);
		d.build_year = built.year;
		d.build_mon = built.mon;
		d.build_day = built.day;
		ui_draw_details(frame_new, &d);
		ui_draw_labels(frame_new, UI_LABEL_NONE, UI_LABEL_NONE, UI_LABEL_OK);
	} else {
		ui_draw_settings(frame_new, set);
		ui_draw_labels(frame_new, UI_LABEL_MINUS, UI_LABEL_PLUS, set->active == UI_SET_COUNT - 1 ? UI_LABEL_DONE : UI_LABEL_OK);
	}
}

/* Start from the time on the screen; with an unset clock, from the firmware's build time */
static void settings_begin(struct ui_settings *s)
{
	struct civil lt = in.lt;

	if (!in.time_ok) {
		local_from_utc(BUILD_UNIX_TIME, st.tz_std_hours, &lt);
	}
	*s = (struct ui_settings){ .hour = lt.hour, .min = lt.min, .day = lt.day, .mon = lt.mon, .year = lt.year,
				   .zone = st.tz_std_hours, .lang = st.lang, .active = UI_SET_HOUR };
}

static void settings_step(struct ui_settings *s, int dir)
{
	int days;

	switch (s->active) {
	case UI_SET_HOUR:
		s->hour = (s->hour + 24 + dir) % 24;
		break;
	case UI_SET_MINUTE:
		s->min = (s->min + 60 + dir) % 60;
		break;
	case UI_SET_DAY:
		days = days_in_month(s->year, s->mon);
		s->day = (s->day - 1 + days + dir) % days + 1;
		break;
	case UI_SET_MONTH:
		s->mon = (s->mon - 1 + 12 + dir) % 12 + 1;
		break;
	case UI_SET_YEAR:
		s->year = CLAMP(s->year + dir, 2025, 2099);
		break;
	case UI_SET_ZONE:
		s->zone = s->zone + dir > 14 ? -12 : (s->zone + dir < -12 ? 14 : s->zone + dir);
		break;
	default:
		/* the language: the settings page follows at once, the rest when it is saved */
		s->lang = (s->lang + LANG_COUNT + dir) % LANG_COUNT;
		ui_set_language(s->lang);
		break;
	}
	s->day = MIN(s->day, days_in_month(s->year, s->mon));
}

/* The RTC keeps UTC: the local time entered is taken as summer time if that is in force then */
static void settings_apply(const struct ui_settings *s)
{
	uint32_t utc = unix_from_civil(s->year, s->mon, s->day, s->hour, s->min, 0) - (uint32_t)(s->zone * 3600);
	struct civil summer;

	local_from_utc(utc - 3600U, s->zone, &summer);
	if (summer.dst && summer.hour == s->hour && summer.day == s->day) {
		utc -= 3600U;
	}
	st.tz_std_hours = (int8_t)s->zone;
	st.lang = (uint8_t)s->lang;
	state_save(&st);
	/* Not inside LOG(): its arguments are evaluated only while the console is on, so on battery the
	 * clock was never written (the timezone above was).
	 */
	int err = rtc_set_unix(utc);

	LOG(err == 0 ? "buttons: clock set to %u, winter timezone UTC%+d\n" :
	    "buttons: could not set the clock (%u, UTC%+d)\n", utc, s->zone);
}

/* A button has been pressed. That press only brings up the labels; the next ones do what the labels
 * say. Ends when no button has been pressed for a while, after "Curăță", or when the settings are
 * saved; the clock face is then drawn again, without the labels, ready for the power to go.
 */
static void session(void)
{
	enum screen scr = SCR_FACE;
	struct ui_settings set = { 0 };
	bool left_face = false, redraw = true, done = false;
	int64_t last_input = k_uptime_get(), last_look = last_input;

	LOG("buttons: labels\n");
	read_inputs();
	(void)board_button_presses();
	while (!done) {
		if (redraw) {
			draw_screen(scr, &set);
			present_fast();
			shown_minute = in.utc / 60;
			redraw = false;
		}
		k_msleep(15);

		const char *line = console_on ? console_line() : NULL;

		if (line != NULL) {
			console_button(line);
		}
		uint8_t pressed = board_button_presses();
		int64_t now = k_uptime_get();

		if (scr == SCR_SETTINGS && pressed == 0) {
			/* a held - or + keeps stepping, at the pace the panel redraws */
			for (int i = 0; i < 2; i++) {
				if (board_button_held_ms(i) >= REPEAT_AFTER_MS) {
					pressed |= (uint8_t)BIT(i);
				}
			}
		}
		if (pressed != 0) {
			last_input = now;
			if (scr == SCR_FACE) {
				left_face = true;
				if (pressed & BIT(0)) {
					scr = SCR_DETAILS;
					LOG("buttons: details\n");
				} else if (pressed & BIT(1)) {
					scr = SCR_SETTINGS;
					settings_begin(&set);
					LOG("buttons: settings\n");
				} else {
					done = true;
					LOG("buttons: full refresh\n");
				}
			} else if (scr == SCR_DETAILS) {
				if (pressed & BIT(2)) {
					scr = SCR_FACE;
				}
			} else if (pressed & BIT(2)) {
				if (++set.active == UI_SET_COUNT) {
					settings_apply(&set);
					done = true;
				}
			} else {
				settings_step(&set, (pressed & BIT(1)) ? 1 : -1);
			}
			redraw = !done;
			continue;
		}
		if (now - last_input >= (scr == SCR_FACE ? LABEL_TIMEOUT_MS :
					 scr == SCR_DETAILS ? DETAILS_TIMEOUT_MS : SETTINGS_TIMEOUT_MS)) {
			LOG("buttons: no press, back to the clock\n");
			break;
		}
		if (scr == SCR_FACE && now - last_look >= 1000) {
			uint32_t utc;
			bool lost;

			last_look = now;
			if (rtc_get_unix(&utc, &lost) == 0 && utc / 60 != shown_minute) {
				read_inputs();          /* the minute has changed under the labels */
				redraw = true;
			}
		}
	}
	ui_set_language(st.lang);               /* a language tried in the settings and not saved is dropped */
	/* the menus leave more ghosting than a minute's change: clean up after them */
	show_clock(left_face ? PRESENT_FULL : PRESENT_DRIVE);
}

/* ---------------------------------------------------------------- USB: stay awake */

static uint32_t number(const char *p)
{
	uint32_t v = 0;

	for (; *p >= '0' && *p <= '9'; p++) {
		v = v * 10 + (uint32_t)(*p - '0');
	}
	return v;
}

/* Returns when the screen needs drawing again: the minute changed, USB came or went, a button was
 * pressed, or a command asks for it. *mode says how the next drawing is to be put on the panel.
 */
static void usb_idle(enum present_mode *mode)
{
	bool usb = board_usb_present();
	const char *line;
	int ticks = 0;

	console_start();
	verbose = usb && !quiet;
	LOG("READY\n");
	for (;;) {
		k_msleep(100);
		while ((line = console_line()) != NULL) {
			if (line[0] == 'T' && line[1] >= '0' && line[1] <= '9') {
				uint32_t t = number(&line[1]);

				printk(rtc_set_unix(t) == 0 ? "clock set to %u\n" : "could not set the clock (%u)\n", t);
				return;
			}
			if (line[0] == 'f') {
				*mode = PRESENT_FULL;
				return;
			}
			if (line[0] == 's') {
				print_stats();
			}
			if (console_button(line)) {
				continue;
			}
			if (line[0] == 'n') {
				pretend_unset = !pretend_unset;
				return;
			}
			if (line[0] == 'q') {           /* bench: run as on battery, where LOG() prints nothing */
				quiet = !quiet;
				verbose = usb && !quiet;
				printk("console output %s\n", quiet ? "off (as on battery)" : "on");
			}
			if (line[0] == 'E') {
				/* bench: the battery-empty screen, until the next minute brings the clock back */
				read_inputs();
				draw_battery_empty();
				present(PRESENT_FULL);
				*mode = PRESENT_FULL;
			}
			if (line[0] == 'a') {           /* bench: arm the minute alarm now and show it */
				printk("arm %d\n", rtc_alarm_arm_next_minute());
				print_stats();
			}
			if ((line[0] == 'm' && line[1] >= '0' && line[1] <= '4') || line[0] == 'h' || line[0] == 'd' ||
			    line[0] == 'e') {
				/* Kept in the FRAM. m<0..4>: how a partial refresh ends; h<ms>: pause before the
				 * discharge; d<n>: frame-rate byte of the discharge cycle; e<ms>: wait before power-down.
				 */
				uint32_t v = 0;

				for (const char *p = &line[1]; *p >= '0' && *p <= '9'; p++) {
					v = v * 10 + (uint32_t)(*p - '0');
				}
				if (line[0] == 'm') {
					st.partial_mode = (uint8_t)v;
				} else if (line[0] == 'h') {
					st.partial_hold_20ms = (uint8_t)MIN(v / 20, 255U);
				} else if (line[0] == 'd') {
					st.discharge_frame_rate = (uint8_t)MIN(v, 5U);
				} else {
					st.settle_10ms = (uint8_t)MIN(v / 10, 255U);
				}
				apply_panel_config();
				state_save(&st);
				print_stats();
			}
			/* bench: i = panel init, r<hex cmd> [hex data...] = raw command, z = empty waveform,
			 * g = start (0x20) and time BUSY, w = load old / new frame into the panel's memories
			 */
			if (line[0] == 'i') {
				printk("init %d\n", epd_bench_init());
			}
			if (line[0] == 'z') {           /* z or z<hex frame-rate byte> */
				uint8_t fr = 0;

				for (const char *p = &line[1]; *p; p++) {
					fr = (uint8_t)(fr << 4 | (*p <= '9' ? *p - '0' : (*p | 0x20) - 'a' + 10));
				}
				printk("empty lut %d\n", epd_bench_empty_lut(fr));
			}
			if (line[0] == 'g') {
				printk("busy %d ms\n", epd_bench_go(6000));
			}
			if (line[0] == 'w') {
				printk("frames %d\n", epd_bench_frames(frame_old, frame_new));
			}
			if (line[0] == 'r') {
				uint8_t bytes[12];
				size_t n = 0;

				for (const char *p = &line[1]; *p && n < sizeof(bytes); ) {
					while (*p == ' ') {
						p++;
					}
					if (!*p) {
						break;
					}
					uint8_t v = 0;

					for (int k = 0; k < 2 && *p && *p != ' '; k++, p++) {
						v = (uint8_t)(v << 4 | (*p <= '9' ? *p - '0' : (*p | 0x20) - 'a' + 10));
					}
					bytes[n++] = v;
				}
				if (n) {
					printk("cmd %02x (%u data) %d\n", bytes[0], (unsigned int)(n - 1),
					       epd_bench_cmd(bytes[0], &bytes[1], n - 1));
				}
			}
			if (line[0] == 'x') {
				/* bench demo: six partial updates in a row, one displayed minute apart */
				for (int i = 1; i <= 6; i++) {
					demo_offset_s = (uint32_t)i * 60U;
					show_clock(PRESENT_AUTO);
					k_msleep(1000);
				}
				demo_offset_s = 0;
				printk("demo done\n");
				return;
			}
		}
		if (board_button_presses() != 0) {
			want_session = true;
			return;
		}
		if (board_usb_present() != usb) {
			return;
		}
		if (++ticks % 10 == 0) {
			uint32_t utc;
			bool lost;

			if (rtc_get_unix(&utc, &lost) == 0 && utc / 60 != shown_minute) {
				return;
			}
		}
	}
}

/* ---------------------------------------------------------------- main */

int main(void)
{
	bool board_ok = board_init();
	bool usb = board_usb_present();
	uint8_t boot_buttons = board_buttons();
	enum present_mode mode = PRESENT_AUTO;
	uint32_t utc = 0;
	bool lost = false;

	verbose = usb;
	if (usb) {
		console_start();
	}
	state_load(&st);
	if (st.lang >= LANG_COUNT) {
		st.lang = LANG_RO;
	}
	ui_set_language(st.lang);
	st.wakes++;
	apply_panel_config();

	/* Battery empty: only a look at the voltage, until it has recovered or USB power is there */
	if (st.low_battery) {
		int32_t mv;

		if (!usb && board_vbat_mv(&mv) == 0 && mv < BATTERY_RECOVERED_MV) {
			board_power_down();     /* does not return on battery */
		}
		st.low_battery = 0;
		mode = PRESENT_FULL;
		boot_buttons = 0;
	}

	bool new_firmware = st.build_time != BUILD_UNIX_TIME;

	if (new_firmware) {
		st.flags = 0;                   /* the renderer may have changed: start from a full refresh */
		st.build_time = BUILD_UNIX_TIME;
	}
	panel_load();

	/* how this wake came about */
	bool alarm_fired = false, alarm_on = false;
	int alarm_minute = 0;

	rtc_get_unix(&utc, &lost);
	if (!usb && rtc_alarm_state(&alarm_fired, &alarm_on, &alarm_minute) == 0) {
		st.n_alarm_wakes += alarm_fired ? 1 : 0;
		st.last_wake_second = (uint8_t)(utc % 60);
	}
	LOG("\nSolar E-Ink clock, build %lu%s%s%s\n", (unsigned long)BUILD_UNIX_TIME, board_ok ? "" : " (board init failed)",
	    new_firmware ? " (new firmware: full refresh)" : "", lost ? " (the clock is not set)" : "");
	if (usb) {
		print_stats();
		rtc_alarm_off();                /* on USB the screen follows the minute by polling */
	}
	want_session = boot_buttons != 0;       /* a button woke the board */

	for (;;) {
		if (want_session) {
			want_session = false;
			session();
		} else {
			if (!board_usb_present()) {
				wait_if_near_minute();
			}
			show_clock(mode);
		}
		mode = PRESENT_AUTO;

		if (!board_usb_present()) {
			if (board_button_presses() != 0) {
				want_session = true;    /* pressed while the screen was being updated */
				continue;
			}
			if (!arm_next_minute()) {
				continue;               /* the minute moved on meanwhile: draw it first */
			}
			st.last_awake_ms = (uint16_t)MIN(k_uptime_get_32(), 65535U);
			state_save(&st);
			board_power_down();     /* does not return on battery */
			rtc_alarm_off();        /* still powered: USB arrived */
		}
		usb_idle(&mode);
	}
	return 0;
}
