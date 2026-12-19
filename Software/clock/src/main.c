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
 * no button has been pressed for a while. From there: a details page, setup and the graphs.
 * Setup shows a QR code: the phone opens a setup page that sends the time, the time zone and the
 * language over Bluetooth (phone.c); "Manual" opens the settings by hand instead (time, date, winter
 * timezone, language: Romanian or English). While the buttons are in use the board stays on.
 *
 * Two states stop the clock from showing a time that looks right and is not:
 *  - the RTC has lost power since it was set: the screen shows phone setup until the time is set,
 *    from a phone, with the buttons or over USB;
 *  - the battery is nearly empty: a "battery empty" screen is drawn once and the board then only
 *    checks the voltage at each wake, until it has recovered or USB power arrives.
 *
 * Ship mode keeps the board off: the Off item on the details page (the time and settings stay), or the
 * console command "ship" for a clock that is to arrive as new (time and settings cleared, phone setup
 * at the first start). The wake timer still powers the board every minute; such a wake switches off
 * again within about a tenth of a second. A button or USB switches the clock on.
 *
 * On USB the rail stays on: the screen follows the minute, and a small console is available
 * (T<unix seconds> sets the clock, f forces a full refresh, s prints the statistics; for bench work
 * m0..m4 selects how a partial refresh ends, h<ms> the pause before its discharge cycle, d<n> that
 * cycle's scan rate, e<ms> the wait before power-down, x runs six partial updates in a row,
 * k0..k2 acts as a press of that button, n shows the face as with an unset clock, E shows the
 * battery-empty screen until the next minute, q switches the console output off and on again, so
 * the code runs as it does on battery, and "ship" / "off" switch off into ship mode).
 *
 * Every five minutes the readings go into the history, a week of them kept in the FRAM (history.c),
 * and as each hour ends, its average, lowest and highest go into the archive, 4.8 years of hours in
 * the RRAM (archive.c). The graphs screen draws them: temperature, humidity or the battery, over 24
 * hours or 7 days from the history, over 30 days or a year from the archive.
 * Console: H prints the end of the history, Hall all of it, Hclear empties it, Hdemo fills it with a made-up week.
 * A does the same for the archive (Aall, Aclear, Ademo with a made-up year), and Aupdate brings it up to date.
 * D sends both, for the data page on the website (data_console below).
 *
 * The radio sends the readings at every minute update as a BTHome broadcast (bthome.c) while the
 * display refreshes, if that is switched on in the settings (off out of the box), and runs the setup
 * service while phone setup is open (phone.c).
 */
#include <string.h>
#include <app_version.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/base64.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/crc.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/util.h>

#include "board.h"
#include "ble.h"
#include "bthome.h"
#include "epd.h"
#include "archive.h"
#include "history.h"
#include "history_demo.h"
#include "phone.h"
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

/* At or above this temperature inside the case every minute is a full refresh, as on the ESP32
 * sensor: in the heat the pixels a partial update leaves alone drift gray within minutes (seen in
 * the sun at 29.5 to 31 degrees, not at 24 to 28). Below it the minutes stay partial, without the flash.
 */
#define WARM_MILLI 28000

/* On battery: below the first value the "battery empty" screen goes up and the minute updates stop;
 * they start again above the second. 3.30 V is where the gauge reads 1 %; the gap keeps a tired
 * cell from going back and forth.
 */
#define BATTERY_EMPTY_MV      3300
#define BATTERY_RECOVERED_MV  3450

/* How long the button labels, and each menu screen, stay without a press */
#define LABEL_TIMEOUT_MS      8000
#define DETAILS_TIMEOUT_MS    20000
#define GRAPH_TIMEOUT_MS      30000
#define SETTINGS_TIMEOUT_MS   30000
#define SETUP_TIMEOUT_MS      180000    /* phone setup, on USB; while a phone is connected it does not run out */
/* On battery the wake timer cuts the power 60 s after the wake whatever the firmware does (TPL5111
 * datasheet, 7.3.1), so phone setup ends at this uptime, in time to leave the panel ready for the cut.
 */
#define BATTERY_SESSION_END_MS 50000
#define REPEAT_AFTER_MS       700       /* a held + or - keeps stepping after this */

static uint8_t frame_new[EPD_BYTES], frame_old[EPD_BYTES];
static struct history_entry hist[HISTORY_CAPACITY];    /* the history, read for the graphs */
static int hist_n;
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

	static const char *const rules[DST_COUNT] = { "EU summer time", "no summer time", "US summer time" };

	printk(err == 0 ? "clock %u (UTC)%s, standard time UTC%+d with %s, language %s, %s time\n" :
	       "clock does not answer (%u)%s, standard time UTC%+d with %s, language %s, %s time\n", utc,
	       lost ? ", not set" : "", st.tz_std_hours, rules[st.dst_rule % DST_COUNT],
	       st.lang == LANG_EN ? "English" : "Romanian", st.clock12 ? "12-hour" : "24-hour");
	char name[5], code[5];

	phone_ids(name, code);
	printk("phone setup: Solar E-Ink %s, code %s, https://%s/#%s-%s-%d\n", name, code, PHONE_SETUP_SITE, name, code,
	       st.bthome ? 1 : 0);
	if (st.bthome) {
		printk("BTHome: on, broadcasting as %s at every update%s\n", ble_name(),
		       bthome_last_error() ? " (last start failed)" : "");
	} else {
		printk("BTHome: off (Settings, Bluetooth)\n");
	}
	printk("ship mode: %s; %u wakes switched off again in ship mode%s\n",
	       st.ship == SHIP_FACTORY ? "on, as new" : st.ship == SHIP_OWNER ? "on" : "off", st.n_ship_wakes,
	       st.time_unset ? "; the time was cleared and is not set yet" : "");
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

/* A new hour has begun: the hours before it go from the history into the archive. It reads the whole
 * history, so the first time it also brings in the week before; the graphs use the same copy.
 */
static void archive_step(uint32_t now)
{
	int64_t start = k_uptime_get();
	int n = history_read(hist, HISTORY_CAPACITY);
	int stored = n < 0 ? n : archive_update(hist, n, now);

	hist_n = MAX(n, 0);
	if (stored < 0) {
		LOG("archive: error %d\n", stored);
	} else {
		LOG("archive: %d hours stored, %d in all (%lld ms)\n", stored, archive_count(), k_uptime_get() - start);
	}
}

static void read_inputs(void)
{
	bool lost = false;

	if (rtc_get_unix(&in.utc, &lost)) {
		in.utc = BUILD_UNIX_TIME;
		lost = true;
	}
	in.time_ok = !lost && !pretend_unset && !st.time_unset;
	local_from_utc(in.utc + demo_offset_s, st.tz_std_hours, st.dst_rule, &in.lt);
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

	/* every five minutes an entry in the history, while the clock has the time */
	if (in.time_ok && demo_offset_s == 0) {
		struct history_entry e = {
			.t = in.utc,
			.temp_c10 = in.sensor_ok ? (int16_t)CLAMP(tenths(in.temp_milli), -400, 850) : HISTORY_NO_TEMP,
			.rh_c10 = in.sensor_ok ? (int16_t)((CLAMP(in.rh_milli, 0, 100000) + 50) / 100) : HISTORY_NO_RH,
			.mv = in.mv_ok ? (int16_t)CLAMP(in.mv, 1, 32767) : HISTORY_NO_MV,
			.flags = (in.usb ? HISTORY_F_USB : 0) | (st.low_battery ? HISTORY_F_STOPPED : 0),
		};
		uint32_t before = history_newest();
		int err = history_add(&e);

		if (err < 0) {
			LOG("history: FRAM error %d\n", err);
		} else if (err > 0) {
			LOG("history: entry stored\n");
			if (before / ARCHIVE_HOUR_S != e.t / ARCHIVE_HOUR_S) {
				archive_step(e.t);
			}
		}
	}
}

/* Set the clock. If it had the time before, the history moves by the same correction, so that each
 * entry keeps the time it had on the clock face. (A clock that had lost the time stored no entries
 * meanwhile.) The archive's hours stay where they are, but set back, the clock forgets the hours that
 * have not happened yet.
 */
static int clock_set(uint32_t utc, bool had_time)
{
	uint32_t before;
	bool lost;
	bool shift = had_time && rtc_get_unix(&before, &lost) == 0 && !lost;
	int err = rtc_set_unix(utc);

	if (err == 0 && shift) {
		int herr = history_shift((int32_t)(utc - before));

		if (herr == 0 && utc + HISTORY_INTERVAL_S / 2 <= before) {
			herr = archive_cut(utc);
		}
		if (herr) {
			LOG("history: FRAM error %d\n", herr);
		}
	}
	return err;
}

static void draw_face(void)
{
	struct ui_clock d = {
		.time_ok = in.time_ok,
		.temp_ok = in.sensor_ok, .temp_milli = in.temp_milli,
		.rh_ok = in.sensor_ok, .rh_milli = in.rh_milli,
		.battery_level = in.mv_ok ? ui_battery_level(in.mv) : 0,
		.usb = in.usb,
		.bluetooth = st.bthome != 0,
		.clock12 = st.clock12 != 0,
	};

	snprintk(d.time, sizeof(d.time), "%02d:%02d", in.lt.hour, in.lt.min);
	d.wday = in.lt.wday;
	d.day = in.lt.day;
	d.mon = in.lt.mon;
	ui_draw_clock(frame_new, &d);
}

/* Phone setup: a QR code of the setup page with this clock's name and code. "Done" only when there
 * is a clock face to go back to.
 */
static void draw_setup(void)
{
	char name[5], code[5], url[80];

	phone_ids(name, code);
	/* the page shows the broadcast switch as the clock has it (the last part), and sends it back */
	snprintk(url, sizeof(url), "https://%s/#%s-%s-%d", PHONE_SETUP_SITE, name, code, st.bthome ? 1 : 0);
	ui_draw_setup(frame_new, url, code, PHONE_SETUP_SITE);
	ui_draw_labels(frame_new, UI_LABEL_MANUAL, UI_LABEL_NONE, in.time_ok ? UI_LABEL_DONE : UI_LABEL_NONE);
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

/* The readings as a BTHome broadcast for Home Assistant. The packet ID follows the minute, so that
 * the receiver takes each minute's readings; a second update within the same minute gets a new one.
 */
static void broadcast_readings(void)
{
	static uint32_t minute;
	static uint8_t extra;
	uint32_t m = in.utc / 60;

	extra = m == minute ? extra + 1 : 0;
	minute = m;
	struct bthome_reading r = {
		.packet_id = (uint8_t)(m * 4 + (extra & 3)),
		.battery_ok = in.mv_ok,
		.battery_level = (uint8_t)(in.mv_ok ? ui_battery_level(in.mv) : 0),
		.battery_mv = (uint16_t)CLAMP(in.mv, 0, 65535),
		.sensor_ok = in.sensor_ok,
		.temp_milli = in.temp_milli,
		.rh_milli = in.rh_milli,
		.usb = in.usb,
	};

	bthome_send(&r);
}

static void show_clock(enum present_mode mode)
{
	read_inputs();
	if (!in.usb && in.mv_ok && in.mv < BATTERY_EMPTY_MV) {
		battery_empty();
		read_inputs();                  /* back: USB has arrived */
		mode = PRESENT_FULL;
	}
	if (in.time_ok) {
		draw_face();
	} else {
		draw_setup();                   /* a clock that is not set asks to be set up */
	}
	LOG("%02d:%02d%s  %d mC  %d m%%RH  battery %d mV (%d %%)%s\n", in.lt.hour, in.lt.min, in.time_ok ? "" : " (not set)",
	    (int)in.temp_milli, (int)in.rh_milli, (int)in.mv, in.mv_ok ? ui_battery_level(in.mv) : 0, in.usb ? "  USB" : "");
	if (st.bthome) {
		broadcast_readings();           /* goes out while the panel refreshes */
	}
	if (in.sensor_ok && in.temp_milli >= WARM_MILLI && memcmp(frame_old, frame_new, EPD_BYTES) != 0) {
		mode = PRESENT_FULL;            /* warm: the whole screen, every minute */
	}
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

enum screen { SCR_FACE, SCR_DETAILS, SCR_SETTINGS, SCR_SETUP, SCR_OFF, SCR_GRAPH };

static int graph_kind;          /* UI_GRAPH_...: what the graphs screen shows */
static int graph_span;          /* over the last 24 hours, 7 days, 30 days or year */
static const uint32_t graph_spans[] = { 86400U, 7 * 86400U, 30 * 86400U, 365 * 86400U };

static void draw_screen(enum screen scr, const struct ui_settings *set)
{
	if (scr == SCR_FACE) {
		draw_face();
		ui_draw_labels(frame_new, UI_LABEL_INFO, UI_LABEL_SETTINGS, UI_LABEL_GRAPHS);
	} else if (scr == SCR_GRAPH) {
		/* the left and middle buttons name the span and the graph they lead to */
		static const enum ui_label next[UI_GRAPH_COUNT] = { UI_LABEL_RH, UI_LABEL_BATTERY, UI_LABEL_TEMP };
		static const enum ui_label next_span[ARRAY_SIZE(graph_spans)] = {
			UI_LABEL_WEEK, UI_LABEL_MONTH, UI_LABEL_YEAR, UI_LABEL_DAY,
		};
		struct ui_graph g = {
			.kind = graph_kind, .now = in.utc, .span_s = graph_spans[graph_span],
			.tz_std_hours = st.tz_std_hours, .dst_rule = st.dst_rule, .e = hist, .n = hist_n,
			.hour = archive_get, .hours = graph_spans[graph_span] > UI_GRAPH_HOURLY_S ? archive_count() : 0,
		};

		int64_t start = k_uptime_get();

		ui_draw_graph(frame_new, &g);
		LOG("graphs: drawn in %lld ms, %d hours in the archive\n", k_uptime_get() - start, g.hours);
		ui_draw_labels(frame_new, next_span[graph_span], next[graph_kind], UI_LABEL_OK);
	} else if (scr == SCR_DETAILS) {
		struct civil built;
		struct ui_details d = {
			.battery_ok = in.mv_ok, .battery_mv = in.mv,
			.battery_level = in.mv_ok ? ui_battery_level(in.mv) : 0,
			.range_ok = st.range_day != 0,
			.temp_min_milli = st.temp_min_c10 * 100, .temp_max_milli = st.temp_max_c10 * 100,
			.rh_min = st.rh_min, .rh_max = st.rh_max, .version = APP_VERSION_STRING,
		};

		bool connected, switching;
		int64_t t0 = k_uptime_get();

		if (board_charger(&connected, &switching) == 0) {
			d.charger = !connected ? UI_CHARGER_DISCONNECTED : switching ? UI_CHARGER_CHARGING : UI_CHARGER_FULL;
			LOG("charger: battery %s, converter %s (%lld ms)\n", connected ? "connected" : "disconnected",
			    switching ? "switching" : "stopped", k_uptime_get() - t0);
		}
		local_from_utc(BUILD_UNIX_TIME, st.tz_std_hours, st.dst_rule, &built);
		d.build_year = built.year;
		d.build_mon = built.mon;
		d.build_day = built.day;
		ui_draw_details(frame_new, &d);
		ui_draw_labels(frame_new, UI_LABEL_OFF, UI_LABEL_NONE, UI_LABEL_OK);
	} else if (scr == SCR_OFF) {
		ui_draw_off(frame_new, UI_OFF_CONFIRM);
		ui_draw_labels(frame_new, UI_LABEL_OFF, UI_LABEL_NONE, UI_LABEL_CANCEL);
	} else if (scr == SCR_SETUP) {
		draw_setup();
	} else {
		ui_draw_settings(frame_new, set);
		ui_draw_labels(frame_new, UI_LABEL_MINUS, UI_LABEL_PLUS, set->active == UI_SET_COUNT - 1 ? UI_LABEL_DONE : UI_LABEL_OK);
	}
}

static struct ui_settings settings_at_open;      /* what the settings showed when they opened */

/* Start from the time on the screen; with an unset clock, from the firmware's build time */
static void settings_begin(struct ui_settings *s)
{
	struct civil lt = in.lt;

	if (!in.time_ok) {
		local_from_utc(BUILD_UNIX_TIME, st.tz_std_hours, st.dst_rule, &lt);
	}
	*s = (struct ui_settings){ .hour = lt.hour, .min = lt.min, .day = lt.day, .mon = lt.mon, .year = lt.year,
				   .zone = st.tz_std_hours, .dst_rule = st.dst_rule, .lang = st.lang, .bthome = st.bthome,
				   .clock12 = st.clock12, .active = UI_SET_HOUR };
	settings_at_open = *s;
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
	case UI_SET_FORMAT:
		s->clock12 = !s->clock12;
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
	case UI_SET_LANG:
		/* the settings page follows at once, the rest when it is saved */
		s->lang = (s->lang + LANG_COUNT + dir) % LANG_COUNT;
		ui_set_language(s->lang);
		break;
	default:
		s->bthome = !s->bthome;
		break;
	}
	s->day = MIN(s->day, days_in_month(s->year, s->mon));
}

/* The RTC keeps UTC: the local time entered is taken as summer time if that is in force then */
static void settings_apply(const struct ui_settings *s)
{
	const struct ui_settings *o = &settings_at_open;
	bool same_time = s->hour == o->hour && s->min == o->min && s->day == o->day && s->mon == o->mon &&
			 s->year == o->year;
	uint32_t utc = 0, now;
	bool write = true, lost;

	if (same_time && in.time_ok && rtc_get_unix(&now, &lost) == 0) {
		/* Time and date left as they were: the clock keeps running, to the second (writing back the
		 * minute shown when the settings opened put it behind by the time spent in them). A new zone
		 * keeps the time on the screen, as before.
		 */
		utc = now - (uint32_t)((s->zone - o->zone) * 3600);
		write = s->zone != o->zone;
	} else {
		struct civil summer;

		utc = unix_from_civil(s->year, s->mon, s->day, s->hour, s->min, 0) - (uint32_t)(s->zone * 3600);
		local_from_utc(utc - 3600U, s->zone, st.dst_rule, &summer);
		if (summer.dst && summer.hour == s->hour && summer.day == s->day) {
			utc -= 3600U;
		}
	}
	st.tz_std_hours = (int8_t)s->zone;
	st.lang = (uint8_t)s->lang;
	st.bthome = s->bthome ? 1 : 0;
	st.clock12 = s->clock12 ? 1 : 0;
	st.setup_boots = 0;
	st.time_unset = 0;
	state_save(&st);
	if (!st.bthome) {
		bthome_stop();                  /* on USB the last readings would otherwise go on being sent */
	}
	if (!write) {
		LOG("buttons: settings saved, the clock left running\n");
		return;
	}
	/* Not inside LOG(): its arguments are evaluated only while the console is on, so on battery the
	 * clock was never written (the timezone above was).
	 */
	int err = clock_set(utc, in.time_ok);

	LOG(err == 0 ? "buttons: clock set to %u, winter timezone UTC%+d\n" :
	    "buttons: could not set the clock (%u, UTC%+d)\n", utc, s->zone);
}

/* What the setup page wrote */
static void phone_apply(const struct phone_setup *p)
{
	st.tz_std_hours = p->std_offset_h;
	st.dst_rule = p->dst_rule;
	st.lang = p->lang;
	if (p->bthome >= 0) {
		st.bthome = (uint8_t)p->bthome;
	}
	if (p->clock12 >= 0) {
		st.clock12 = (uint8_t)p->clock12;
	}
	st.setup_boots = 0;
	st.time_unset = 0;
	state_save(&st);
	ui_set_language(st.lang);
	int err = clock_set(p->utc, in.time_ok);

	LOG(err == 0 ? "phone: clock set to %u, standard time UTC%+d, summer-time rule %u, language %u, BTHome %d, 12 h %d\n" :
	    "phone: could not set the clock (%u, UTC%+d, rule %u, language %u, BTHome %d, 12 h %d)\n", p->utc,
	    p->std_offset_h, p->dst_rule, p->lang, p->bthome, p->clock12);
}

/* ---------------------------------------------------------------- ship mode */

/* On battery in ship mode the wake timer still powers the board every 60 s (its interval comes from a
 * resistor). Such a wake switches off again at once. A wake that comes at any other time (a button
 * press, even one too short to be seen at start-up) or with USB switches the clock on. The wakes are
 * told apart by the time since the previous one, measured on the RTC to 1/100 s.
 */
#define SHIP_TIMER_MIN_CS 5900          /* the timer's 60 s, with room for its tolerance */
#define SHIP_TIMER_MAX_CS 6100

/* The start of this wake on the RTC's clock, in 1/100 s */
static bool wake_start_cs(uint64_t *start)
{
	int64_t up = k_uptime_get();
	uint32_t now;
	uint8_t centi;
	bool lost;

	if (rtc_get_centi(&now, &centi, &lost)) {
		return false;
	}
	*start = (uint64_t)now * 100U + centi - (uint64_t)(up / 10);
	return true;
}

static void ship_mark(uint64_t start)
{
	st.ship_last = (uint32_t)(start / 100U);
	st.ship_last_centi = (uint8_t)(start % 100U);
	st.ship_synced = 1;
}

/* Called first thing at every start in ship mode. Returns only if the clock is to switch on. */
static void ship_check(bool usb, uint8_t boot_buttons)
{
	uint64_t start = 0;
	bool rtc_ok = wake_start_cs(&start);
	int64_t elapsed = (int64_t)(start - ((uint64_t)st.ship_last * 100U + st.ship_last_centi));

	if (!usb && boot_buttons == 0 && rtc_ok &&
	    (!st.ship_synced || (elapsed >= SHIP_TIMER_MIN_CS && elapsed <= SHIP_TIMER_MAX_CS))) {
		ship_mark(start);       /* the first wake after USB was unplugged sets the rhythm */
		st.n_ship_wakes++;
		state_save(&st);
		board_power_down();     /* does not return on battery */
	}
	LOG("ship mode: switching on (%s)\n", usb ? "USB" : boot_buttons ? "button" : !rtc_ok ? "no RTC" : "a wake out of rhythm");
	st.ship = SHIP_OFF;
	state_save(&st);
}

/* Switch off into ship mode. factory: as a new clock (settings back to their defaults, the time to be
 * set again with phone setup); otherwise the time and settings stay. With USB in, the rail stays on:
 * the clock waits for the cable to go, and a button press cancels.
 */
static void ship_enter(bool factory)
{
	uint64_t start;

	if (factory) {
		st.tz_std_hours = 2;
		st.dst_rule = DST_EU;
		st.lang = LANG_RO;
		st.bthome = 0;                  /* out of the box the clock broadcasts nothing */
		st.clock12 = 0;
		st.time_unset = 1;
		st.setup_boots = STATE_SETUP_BOOTS_NEW;
		st.range_day = 0;
		history_clear();                /* a new owner starts with an empty history */
		archive_clear();
		ui_set_language(st.lang);
	}
	rtc_alarm_off();
	bthome_stop();                          /* a switched-off clock says nothing */
	ui_draw_off(frame_new, factory ? UI_OFF_FACTORY : UI_OFF_OWNER);
	present(PRESENT_FULL);
	st.ship = factory ? SHIP_FACTORY : SHIP_OWNER;
	st.ship_synced = 0;
	if (!board_usb_present() && wake_start_cs(&start)) {
		ship_mark(start);       /* on battery the timer counts its minute from the start of this wake */
	}
	state_save(&st);
	LOG("ship mode: on%s; unplug USB to switch off, or press a button to cancel\n", factory ? ", as new" : "");
	(void)board_button_presses();
	while (board_usb_present()) {
		const char *line = console_on ? console_line() : NULL;

		k_msleep(100);
		if (line != NULL) {
			console_button(line);
		}
		if (board_button_presses() != 0) {
			LOG("ship mode: cancelled\n");
			break;
		}
	}
	if (!board_usb_present()) {
		st.last_awake_ms = (uint16_t)MIN(k_uptime_get_32(), 65535U);
		state_save(&st);
		board_power_down();     /* does not return on battery */
	}
	st.ship = SHIP_OFF;             /* cancelled, or USB came back while switching off */
	state_save(&st);
	read_inputs();
	show_clock(PRESENT_FULL);
}

/* A button has been pressed. That press only brings up the labels; the next ones do what the labels
 * say. Ends when no button has been pressed for a while, or when the settings are saved; the clock
 * face is then drawn again, without the labels, ready for the power to go.
 */
static void session(enum screen start)
{
	enum screen scr = start;
	struct ui_settings set = { 0 };
	bool left_face = false, redraw = true, done = false, switch_off = false;
	bool clean = start == SCR_SETTINGS || start == SCR_SETUP;     /* the next draw is a full refresh */
	int64_t last_input = k_uptime_get(), last_look = last_input;
	struct phone_setup from_phone;

	read_inputs();
	(void)board_button_presses();
	if (scr == SCR_SETTINGS) {
		settings_begin(&set);
	} else if (scr == SCR_SETUP) {
		int err = phone_start();

		LOG(err ? "phone setup: Bluetooth error %d\n" : "phone setup: advertising\n", err);
	}
	LOG("buttons: %s\n", scr == SCR_FACE ? "labels" : scr == SCR_SETUP ? "phone setup" : "settings");
	while (!done) {
		if (redraw) {
			draw_screen(scr, &set);
			if (clean) {
				/* the quick menu refresh leaves ghosts of the screen before: on the details and
				 * settings pages they get in the way, and on the setup screen they can spoil the QR code
				 */
				present(PRESENT_FULL);
				clean = false;
			} else {
				present_fast();
			}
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
					clean = true;
					LOG("buttons: details\n");
				} else if (pressed & BIT(1)) {
					scr = SCR_SETUP;
					clean = true;
					int err = phone_start();

					LOG(err ? "phone setup: Bluetooth error %d\n" : "buttons: phone setup, advertising\n", err);
				} else {
					/* the graphs: temperature over the last 24 hours first */
					scr = SCR_GRAPH;
					clean = true;
					graph_kind = UI_GRAPH_TEMP;
					graph_span = 0;
					hist_n = history_read(hist, HISTORY_CAPACITY);
					LOG("buttons: graphs, %d entries in the history\n", hist_n);
					hist_n = MAX(hist_n, 0);
				}
			} else if (scr == SCR_DETAILS) {
				if (pressed & BIT(0)) {
					scr = SCR_OFF;          /* Off: asks first */
				} else if (pressed & BIT(2)) {
					scr = SCR_FACE;
				}
			} else if (scr == SCR_OFF) {
				if (pressed & BIT(0)) {
					switch_off = done = true;
					LOG("buttons: switch off\n");
				} else if (pressed & BIT(2)) {
					scr = SCR_DETAILS;      /* Cancel */
				}
			} else if (scr == SCR_GRAPH) {
				if (pressed & BIT(0)) {
					graph_span = (graph_span + 1) % (int)ARRAY_SIZE(graph_spans);
				} else if (pressed & BIT(1)) {
					graph_kind = (graph_kind + 1) % UI_GRAPH_COUNT;
				} else {
					scr = SCR_FACE;         /* OK */
				}
				/* a new graph needs the full refresh: a quick one would leave the old curve as a ghost */
				clean = scr == SCR_GRAPH;
			} else if (scr == SCR_SETUP) {
				if (pressed & BIT(0)) {         /* Manual: the settings by hand */
					phone_stop();
					scr = SCR_SETTINGS;
					clean = true;
					settings_begin(&set);
					LOG("buttons: settings\n");
				} else if ((pressed & BIT(2)) && in.time_ok) {
					done = true;            /* Done: back to the clock */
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
		if (scr == SCR_SETUP) {
			phone_poll();
			if (phone_take(&from_phone)) {
				phone_apply(&from_phone);
				/* the page reads back that it worked, then hangs up: give it up to 2 s */
				for (int waited = 0; waited < 2000 && phone_connected(); waited += 20) {
					k_msleep(20);
				}
				left_face = true;       /* from the setup screen to the clock: a full refresh */
				break;
			}
			if (phone_connected() && board_usb_present()) {
				last_input = now;       /* a phone is busy with the clock */
			}
			if (!board_usb_present() && now >= BATTERY_SESSION_END_MS) {
				LOG("phone setup: the wake timer's minute is nearly over\n");
				break;
			}
		}
		if (scr == SCR_GRAPH && !board_usb_present() && now >= BATTERY_SESSION_END_MS) {
			/* on battery: back to the clock before the wake timer cuts the power */
			LOG("graphs: the wake timer's minute is nearly over\n");
			break;
		}
		if (now - last_input >= (scr == SCR_FACE ? LABEL_TIMEOUT_MS :
					 scr == SCR_GRAPH ? GRAPH_TIMEOUT_MS :
					 scr == SCR_DETAILS || scr == SCR_OFF ? DETAILS_TIMEOUT_MS :
					 scr == SCR_SETUP ? SETUP_TIMEOUT_MS : SETTINGS_TIMEOUT_MS)) {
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
	phone_stop();
	ui_set_language(st.lang);               /* a language tried in the settings and not saved is dropped */
	if (switch_off) {
		ship_enter(false);
		return;
	}
	/* the menus leave more ghosting than a minute's change: clean up after them */
	show_clock(left_face ? PRESENT_FULL : PRESENT_DRIVE);
}

/* ---------------------------------------------------------------- USB: stay awake */

/* H: how much the history holds and its last entries (Hall: every entry); Hclear empties it; Hdemo replaces it with a
 * made-up week up to now, to look at the graphs on the bench (Hclear afterwards).
 */
static void history_console(const char *arg)
{
	if (strcmp(arg, "clear") == 0) {
		printk("history cleared (%d)\n", history_clear());
		return;
	}
	if (strcmp(arg, "demo") == 0) {
		read_inputs();
		if (!in.time_ok) {
			printk("set the clock first\n");
			return;
		}
		int n = history_demo(in.utc - HISTORY_INTERVAL_S, st.tz_std_hours, st.dst_rule, hist, HISTORY_CAPACITY);
		int err = history_clear();

		for (int i = 0; i < n && err >= 0; i++) {
			err = history_add(&hist[i]);
		}
		printk("history: %d made-up entries%s; Hclear removes them\n", n, err < 0 ? " (FRAM error)" : "");
	}
	int n = history_read(hist, HISTORY_CAPACITY);

	if (n <= 0) {
		printk(n < 0 ? "history: FRAM error %d\n" : "history: empty\n", n);
		return;
	}
	printk("history: %d of %d entries, %u.%u days, from %u to %u (UTC)\n", n, HISTORY_CAPACITY,
	       (hist[n - 1].t - hist[0].t) / 86400U, (hist[n - 1].t - hist[0].t) % 86400U * 10U / 86400U,
	       hist[0].t, hist[n - 1].t);
	for (int i = strcmp(arg, "all") == 0 ? 0 : MAX(n - 6, 0); i < n; i++) {
		const struct history_entry *e = &hist[i];
		char temp[16] = "--", rh[16] = "--", mv[16] = "--";
		int t10 = e->temp_c10 < 0 ? -e->temp_c10 : e->temp_c10;
		struct civil lt;

		local_from_utc(e->t, st.tz_std_hours, st.dst_rule, &lt);
		if (e->temp_c10 != HISTORY_NO_TEMP) {
			snprintk(temp, sizeof(temp), "%s%d.%d", e->temp_c10 < 0 ? "-" : "", t10 / 10, t10 % 10);
		}
		if (e->rh_c10 != HISTORY_NO_RH) {
			snprintk(rh, sizeof(rh), "%d.%d", e->rh_c10 / 10, e->rh_c10 % 10);
		}
		if (e->mv != HISTORY_NO_MV) {
			snprintk(mv, sizeof(mv), "%d", e->mv);
		}
		printk("  %02d.%02d %02d:%02d  %s C  %s %%  %s mV%s%s\n", lt.day, lt.mon, lt.hour, lt.min, temp, rh, mv,
		       (e->flags & HISTORY_F_USB) ? "  USB" : "", (e->flags & HISTORY_F_STOPPED) ? "  stopped" : "");
	}
}

/* A: how much the archive holds and its last hours (Aall: every hour); Aclear empties it; Ademo replaces it with a
 * made-up year up to the last hour, to look at the graphs on the bench (Aclear afterwards: the next hour brings the
 * history's week back in); Aupdate stores the hours that are over now, as the start of a new hour does.
 */
static void archive_console(const char *arg)
{
	int64_t start = k_uptime_get();
	struct archive_hour h;
	int err = 0;

	if (strcmp(arg, "clear") == 0) {
		err = archive_clear();
		printk("archive cleared (%d, %lld ms)\n", err, k_uptime_get() - start);
		return;
	}
	if (strcmp(arg, "demo") == 0 || strcmp(arg, "update") == 0) {
		read_inputs();
		if (!in.time_ok) {
			printk("set the clock first\n");
			return;
		}
	}
	if (strcmp(arg, "demo") == 0) {
		int n = 0, hours = 365 * 24;

		err = archive_clear();
		for (int i = 0; i < hours && err >= 0; i++) {
			if (archive_demo(in.utc / ARCHIVE_HOUR_S * ARCHIVE_HOUR_S, i, hours, st.tz_std_hours, st.dst_rule, &h)) {
				err = archive_add(&h);
				n += err > 0;
			}
		}
		printk("archive: %d made-up hours%s (%lld ms); Aclear removes them\n", n, err < 0 ? " (RRAM error)" : "",
		       k_uptime_get() - start);
		start = k_uptime_get();
	}
	if (strcmp(arg, "update") == 0) {
		archive_step(in.utc);
		start = k_uptime_get();
	}
	int n = archive_count();
	uint32_t newest = archive_newest();

	printk("archive: %d hours (%lld ms to read it), newest %u (UTC)\n", n, k_uptime_get() - start, newest);
	for (int i = strcmp(arg, "all") == 0 ? 0 : MAX(n - 6, 0); i < n; i++) {
		char temp[3][16], rh[3][16], mv[16] = "--";
		struct civil lt;

		if (!archive_get(i, &h)) {
			printk("  %d: damaged\n", i);
			continue;
		}
		const int16_t t3[3] = { h.temp_c10, h.temp_min_c10, h.temp_max_c10 };
		const int16_t r3[3] = { h.rh_c10, h.rh_min_c10, h.rh_max_c10 };

		for (int k = 0; k < 3; k++) {
			int t10 = t3[k] < 0 ? -t3[k] : t3[k];

			snprintk(temp[k], sizeof(temp[k]), t3[k] == HISTORY_NO_TEMP ? "--" : "%s%d.%d", t3[k] < 0 ? "-" : "",
				 t10 / 10, t10 % 10);
			snprintk(rh[k], sizeof(rh[k]), r3[k] == HISTORY_NO_RH ? "--" : "%d.%d", r3[k] / 10, r3[k] % 10);
		}
		if (h.mv != HISTORY_NO_MV) {
			snprintk(mv, sizeof(mv), "%d", h.mv);
		}
		local_from_utc(h.t, st.tz_std_hours, st.dst_rule, &lt);
		printk("  %02d.%02d.%04d %02d:00  %s C (%s..%s)  %s %% (%s..%s)  %s mV  %d readings%s%s\n", lt.day, lt.mon,
		       lt.year, lt.hour, temp[0], temp[1], temp[2], rh[0], rh[1], rh[2], mv, h.readings,
		       (h.flags & HISTORY_F_USB) ? "  USB" : "", (h.flags & HISTORY_F_STOPPED) ? "  stopped" : "");
	}
}

static uint32_t number(const char *p)
{
	uint32_t v = 0;

	for (; *p >= '0' && *p <= '9'; p++) {
		v = v * 10 + (uint32_t)(*p - '0');
	}
	return v;
}

/* D: everything the clock has stored, for the data page (dantudose.github.io/solar-e-ink/data/), which
 * reads it over the USB cable. D<UTC>: only what is from that time on. Lines:
 *
 *   #D 1 <firmware> <clock ID> <UTC now> <hours> <entries> <from>   (1: this layout; the counts that follow)
 *   #A <base64> <CRC>   archive hours, 16 bytes each: UTC of the hour's start (uint32); temperature, its
 *                       lowest and highest (int16, tenths of a degree, -32768: none); humidity, its lowest
 *                       and highest (half percent steps, 255: none); battery ((mV - 2500) / 10, 255: none);
 *                       flags (1: on USB power, 2: battery empty); how many readings it was made from
 *   #H <base64> <CRC>   history entries, 12 bytes each: UTC (uint32); temperature (int16, tenths of a degree,
 *                       -32768: none); humidity (int16, tenths of a percent, -1: none); battery (int16, mV,
 *                       0: none); flags (as above, 4: made up by Hdemo); 0
 *   #E <hours> <entries>  what was sent
 *
 * Little-endian, oldest first; each line's CRC is CRC-16/CCITT-FALSE of its bytes, in hex. The clock ID is
 * the one in its Bluetooth name.
 */
#define DATA_HOURS_PER_LINE   24
#define DATA_ENTRIES_PER_LINE 32

static void data_line(char kind, const uint8_t *raw, size_t n)
{
	static char text[(DATA_HOURS_PER_LINE * 16 + 2) / 3 * 4 + 1];
	size_t len;

	if (base64_encode((uint8_t *)text, sizeof(text), &len, raw, n) == 0) {
		printk("#%c %s %04X\n", kind, text, crc16_itu_t(0xFFFF, raw, n));
	}
}

static void data_console(const char *arg)
{
	static uint8_t raw[MAX(DATA_HOURS_PER_LINE * 16, DATA_ENTRIES_PER_LINE * 12)];
	uint32_t from = number(arg);
	int skip = 0, sent_hours = 0, sent_entries = 0, k = 0;
	char name[5], code[5];
	struct archive_hour h;

	read_inputs();                          /* the time now (and the history and archive up to date) */
	int first = archive_find(from), hours = archive_count(), n = history_read(hist, HISTORY_CAPACITY);

	hist_n = MAX(n, 0);
	while (skip < hist_n && hist[skip].t < from) {
		skip++;
	}
	phone_ids(name, code);
	printk("#D 1 %s %s %u %d %d %u\n", APP_VERSION_STRING, name, in.time_ok ? in.utc : 0, hours - first, hist_n - skip,
	       from);
	for (int i = first; i < hours; i++) {
		if (!archive_get(i, &h)) {
			continue;               /* damaged */
		}
		uint8_t *p = &raw[k++ * 16];

		sys_put_le32(h.t, p);
		sys_put_le16((uint16_t)h.temp_c10, p + 4);
		sys_put_le16((uint16_t)h.temp_min_c10, p + 6);
		sys_put_le16((uint16_t)h.temp_max_c10, p + 8);
		p[10] = h.rh_c10 < 0 ? 255 : (uint8_t)(h.rh_c10 / 5);
		p[11] = h.rh_min_c10 < 0 ? 255 : (uint8_t)(h.rh_min_c10 / 5);
		p[12] = h.rh_max_c10 < 0 ? 255 : (uint8_t)(h.rh_max_c10 / 5);
		p[13] = h.mv <= 0 ? 255 : (uint8_t)((h.mv - 2500) / 10);
		p[14] = h.flags;
		p[15] = h.readings;
		sent_hours++;
		if (k == DATA_HOURS_PER_LINE) {
			data_line('A', raw, k * 16);
			k = 0;
		}
	}
	if (k > 0) {
		data_line('A', raw, k * 16);
		k = 0;
	}
	for (int i = skip; i < hist_n; i++) {
		uint8_t *p = &raw[k++ * 12];

		sys_put_le32(hist[i].t, p);
		sys_put_le16((uint16_t)hist[i].temp_c10, p + 4);
		sys_put_le16((uint16_t)hist[i].rh_c10, p + 6);
		sys_put_le16((uint16_t)hist[i].mv, p + 8);
		p[10] = hist[i].flags;
		p[11] = 0;
		sent_entries++;
		if (k == DATA_ENTRIES_PER_LINE) {
			data_line('H', raw, k * 12);
			k = 0;
		}
	}
	if (k > 0) {
		data_line('H', raw, k * 12);
	}
	printk("#E %d %d\n", sent_hours, sent_entries);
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
				uint32_t now;
				bool lost = true;

				(void)rtc_get_unix(&now, &lost);
				int err = clock_set(t, !lost && !st.time_unset);

				if (err == 0 && st.time_unset) {
					st.time_unset = 0;
					state_save(&st);
				}
				printk(err == 0 ? "clock set to %u\n" : "could not set the clock (%u)\n", t);
				return;
			}
			if (strcmp(line, "ship") == 0 || strcmp(line, "off") == 0) {
				/* ship: switch off as a new clock (for the factory); off: as from the menu */
				ship_enter(line[0] == 's');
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
			if (line[0] == 'H') {
				history_console(&line[1]);
			}
			if (line[0] == 'A') {
				archive_console(&line[1]);
			}
			if (line[0] == 'D') {
				data_console(&line[1]);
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
	if (st.dst_rule >= DST_COUNT) {
		st.dst_rule = DST_EU;
	}
	ui_set_language(st.lang);

	/* Ship mode: a wake of the wake timer switches straight off again; a button or USB switches on */
	if (st.ship != SHIP_OFF) {
		ship_check(usb, boot_buttons);
		mode = PRESENT_FULL;            /* the panel shows the "off" picture */
		boot_buttons = 0;               /* the press that switched the clock on does not open the menus */
	}
	st.wakes++;
	apply_panel_config();

	/* Battery empty: only a look at the voltage, until it has recovered or USB power is there */
	if (st.low_battery) {
		int32_t mv;

		if (!usb && board_vbat_mv(&mv) == 0 && mv < BATTERY_RECOVERED_MV) {
			uint32_t now;
			bool lost;

			/* the history goes on, every five minutes: it shows the battery recover */
			if (rtc_get_unix(&now, &lost) == 0 && !lost && history_due(now)) {
				read_inputs();
			}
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
	LOG("\nSolar E-Ink clock %s, build %lu%s%s%s\n", APP_VERSION_STRING, (unsigned long)BUILD_UNIX_TIME, board_ok ? "" : " (board init failed)",
	    new_firmware ? " (new firmware: full refresh)" : "", lost ? " (the clock is not set)" : "");
	if (usb) {
		print_stats();
		rtc_alarm_off();                /* on USB the screen follows the minute by polling */
	}
	want_session = boot_buttons != 0;       /* a button woke the board */
	/* A clock that is not set opens phone setup by itself: on USB always, on battery for the first
	 * STATE_SETUP_BOOTS_NEW wakes of a new board (each wake can listen for about 50 s); after that a
	 * button press opens it.
	 */
	if (!want_session && (lost || st.time_unset) && (usb || st.setup_boots > 0)) {
		if (!usb) {
			st.setup_boots--;
			state_save(&st);
		}
		want_session = true;
	}

	for (;;) {
		if (want_session) {
			want_session = false;
			read_inputs();
			/* set clock: the labels first; clock not set: phone setup, or the settings if BTN0
			 * ("Manual" on the setup screen) woke the board
			 */
			session(in.time_ok ? SCR_FACE : (boot_buttons & BIT(0)) ? SCR_SETTINGS : SCR_SETUP);
			boot_buttons = 0;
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
