#include "phone.h"
#include "ble.h"
#include "bthome.h"
#include "timeutil.h"

#include <errno.h>
#include <stdio.h>
#include <string.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/conn.h>
#include <zephyr/bluetooth/gatt.h>
#include <zephyr/bluetooth/hci.h>
#include <zephyr/bluetooth/uuid.h>
#include <zephyr/drivers/hwinfo.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/crc.h>

/* The service and its two characteristics. The setup page uses the same numbers. */
#define UUID_SERVICE BT_UUID_128_ENCODE(0x31c6493b, 0x4dac, 0x4e79, 0x8d90, 0x898e1f132312)
#define UUID_SETUP   BT_UUID_128_ENCODE(0x31c6493c, 0x4dac, 0x4e79, 0x8d90, 0x898e1f132312)
#define UUID_STATUS  BT_UUID_128_ENCODE(0x31c6493d, 0x4dac, 0x4e79, 0x8d90, 0x898e1f132312)

/* What the page writes to "setup", little-endian:
 *   0  format: 1, 2 or 3 (10, 11 or 12 bytes)
 *   1  language: 0 Romanian, 1 English
 *   2  this clock's code, 16 bits
 *   4  UTC, seconds since 1970, 32 bits
 *   8  standard (winter) offset from UTC in hours, signed
 *   9  summer-time rule: 0 EU, 1 none, 2 US
 *  10  formats 2 and 3: broadcast the readings for Home Assistant (BTHome), 0 or 1; in format 3 also 0xFF,
 *      leave it as it is
 *  11  format 3 only: 12-hour time, 0 or 1
 * "status" then reads as one byte: one of the STATUS_ values. Format 1 (10 bytes) leaves the broadcast
 * as it is; the page sends it when the address it was opened with does not say what the clock has.
 * Formats 1 and 2 leave the time format as it is. Firmware before 1.2.0 refuses 12 bytes with an
 * "invalid length" error: the page then sends format 2 or 1.
 */
#define SETUP_LEN_1  10
#define SETUP_LEN_2  11
#define SETUP_LEN_3  12
#define UTC_EARLIEST 1735689600U        /* 2025-01-01: anything older is not a phone's clock */
enum { STATUS_NONE, STATUS_OK, STATUS_WRONG_CODE, STATUS_BAD_VALUE };

static uint16_t code_value;
static char name_suffix[5], code_text[5];

static volatile bool active, advertising, enabled;
static struct bt_conn *volatile current;
static uint8_t status;

static struct k_spinlock lock;
static struct phone_setup pending;
static bool have_pending;

static void make_ids(void)
{
	uint8_t id[16];
	ssize_t n = hwinfo_get_device_id(id, sizeof(id));

	if (n < 0) {
		n = 0;
	}
	/* the name is heard by anyone nearby, the code only by whoever sees the screen: different hashes */
	code_value = (uint16_t)(1000 + crc32_ieee(id, n) % 9000);
	snprintf(code_text, sizeof(code_text), "%u", code_value);
	snprintf(name_suffix, sizeof(name_suffix), "%04X", crc16_ccitt(0xFFFF, id, n));
}

void phone_ids(char name[5], char code[5])
{
	if (code_value == 0) {
		make_ids();
	}
	memcpy(name, name_suffix, 5);
	memcpy(code, code_text, 5);
}

static ssize_t write_setup(struct bt_conn *conn, const struct bt_gatt_attr *attr, const void *buf, uint16_t len,
			   uint16_t offset, uint8_t flags)
{
	const uint8_t *p = buf;

	ARG_UNUSED(conn);
	ARG_UNUSED(attr);
	ARG_UNUSED(flags);
	if (offset != 0 || len < SETUP_LEN_1 || len > SETUP_LEN_3) {
		return BT_GATT_ERR(BT_ATT_ERR_INVALID_ATTRIBUTE_LEN);
	}
	if (p[0] != len - SETUP_LEN_1 + 1) {
		status = STATUS_BAD_VALUE;
		return len;
	}
	if (sys_get_le16(&p[2]) != code_value) {
		status = STATUS_WRONG_CODE;
		return len;
	}
	struct phone_setup s = {
		.utc = sys_get_le32(&p[4]), .std_offset_h = (int8_t)p[8], .dst_rule = p[9], .lang = p[1],
		.bthome = len >= SETUP_LEN_2 ? (int8_t)p[10] : -1,
		.clock12 = len == SETUP_LEN_3 ? (int8_t)p[11] : -1,
	};

	if (s.lang >= LANG_COUNT || s.dst_rule >= DST_COUNT || s.std_offset_h < -12 || s.std_offset_h > 14 ||
	    s.utc < UTC_EARLIEST || s.bthome < -1 || s.bthome > 1 || (len == SETUP_LEN_2 && s.bthome < 0) ||
	    s.clock12 > 1 || (len == SETUP_LEN_3 && s.clock12 < 0)) {
		status = STATUS_BAD_VALUE;
		return len;
	}
	/* the RTC is written from the main loop, not from the Bluetooth thread */
	k_spinlock_key_t key = k_spin_lock(&lock);

	pending = s;
	have_pending = true;
	k_spin_unlock(&lock, key);
	status = STATUS_OK;
	return len;
}

static ssize_t read_status(struct bt_conn *conn, const struct bt_gatt_attr *attr, void *buf, uint16_t len,
			   uint16_t offset)
{
	return bt_gatt_attr_read(conn, attr, buf, len, offset, &status, sizeof(status));
}

BT_GATT_SERVICE_DEFINE(setup_service,
	BT_GATT_PRIMARY_SERVICE(BT_UUID_DECLARE_128(UUID_SERVICE)),
	BT_GATT_CHARACTERISTIC(BT_UUID_DECLARE_128(UUID_SETUP), BT_GATT_CHRC_WRITE, BT_GATT_PERM_WRITE,
			       NULL, write_setup, NULL),
	BT_GATT_CHARACTERISTIC(BT_UUID_DECLARE_128(UUID_STATUS), BT_GATT_CHRC_READ, BT_GATT_PERM_READ,
			       read_status, NULL, NULL),
);

static void connected(struct bt_conn *conn, uint8_t err)
{
	advertising = false;            /* a connection ends connectable advertising */
	if (err != 0) {
		return;                 /* phone_poll() advertises again */
	}
	current = bt_conn_ref(conn);
	status = STATUS_NONE;
}

static void disconnected(struct bt_conn *conn, uint8_t reason)
{
	ARG_UNUSED(reason);
	if (current == conn) {
		bt_conn_unref(conn);
		current = NULL;
	}
}

BT_CONN_CB_DEFINE(conn_callbacks) = {
	.connected = connected,
	.disconnected = disconnected,
};

static const struct bt_data ad[] = {
	BT_DATA_BYTES(BT_DATA_FLAGS, (BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR)),
	BT_DATA_BYTES(BT_DATA_UUID128_ALL, UUID_SERVICE),
};

static int advertise(void)
{
	const char *name = ble_name();
	const struct bt_data sd[] = {
		BT_DATA(BT_DATA_NAME_COMPLETE, name, strlen(name)),
	};
	int err = bt_le_adv_start(BT_LE_ADV_CONN_FAST_1, ad, ARRAY_SIZE(ad), sd, ARRAY_SIZE(sd));

	advertising = err == 0 || err == -EALREADY;
	return advertising ? 0 : err;
}

int phone_start(void)
{
	if (code_value == 0) {
		make_ids();
	}
	if (!enabled) {
		int err = ble_enable();

		if (err) {
			return err;
		}
		enabled = true;
	}
	bthome_stop();                  /* one advertiser: the setup service takes it over */
	active = true;
	status = STATUS_NONE;
	return current != NULL ? 0 : advertise();
}

void phone_poll(void)
{
	if (active && enabled && current == NULL && !advertising) {
		advertise();
	}
}

void phone_stop(void)
{
	active = false;
	if (!enabled) {
		return;
	}
	bt_le_adv_stop();
	advertising = false;
	if (current != NULL) {
		bt_conn_disconnect(current, BT_HCI_ERR_REMOTE_USER_TERM_CONN);
	}
}

bool phone_connected(void)
{
	return current != NULL;
}

bool phone_take(struct phone_setup *setup)
{
	k_spinlock_key_t key = k_spin_lock(&lock);
	bool got = have_pending;

	if (got) {
		*setup = pending;
		have_pending = false;
	}
	k_spin_unlock(&lock, key);
	return got;
}
