#include "bthome.h"
#include "ble.h"

#include <string.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/gap.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/util.h>

/* Service data: UUID 0xFCD2 (little-endian), device information, then the objects in ascending order
 * of object ID, as the format requires.
 */
#define DEVICE_INFO    0x40             /* BTHome v2, not encrypted, sent at a regular interval */
#define OBJ_PACKET_ID  0x00             /* uint8 */
#define OBJ_BATTERY    0x01             /* uint8, % */
#define OBJ_TEMP       0x02             /* sint16, 0.01 C */
#define OBJ_HUMIDITY   0x03             /* uint16, 0.01 % */
#define OBJ_VOLTAGE    0x0C             /* uint16, 0.001 V */
#define OBJ_POWER      0x10             /* binary: 1 = on (USB power present) */

static uint8_t service_data[24];
static uint8_t service_len;
static volatile bool wanted, broadcasting;
static volatile int last_error;

static void start_broadcast(void)
{
	if (!wanted) {
		return;
	}
	const char *name = ble_name();
	const struct bt_data ad[] = {
		BT_DATA_BYTES(BT_DATA_FLAGS, (BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR)),   /* BlueZ needs the flags */
		BT_DATA(BT_DATA_SVC_DATA16, service_data, service_len),
	};
	const struct bt_data sd[] = {            /* the name, for receivers that scan actively */
		BT_DATA(BT_DATA_NAME_COMPLETE, name, strlen(name)),
	};

	if (broadcasting) {
		bt_le_adv_stop();
	}
	/* Scannable, not connectable, from the identity address: Home Assistant knows a BTHome device by
	 * its address, so it must not change (non-connectable advertising would otherwise use a random one)
	 */
	int err = bt_le_adv_start(BT_LE_ADV_PARAM(BT_LE_ADV_OPT_SCANNABLE | BT_LE_ADV_OPT_USE_IDENTITY,
						  BT_GAP_ADV_FAST_INT_MIN_2, BT_GAP_ADV_FAST_INT_MAX_2, NULL),
				  ad, ARRAY_SIZE(ad), sd, ARRAY_SIZE(sd));

	last_error = err;
	broadcasting = err == 0;
}

void bthome_send(const struct bthome_reading *r)
{
	uint8_t *p = service_data;

	*p++ = 0xD2;
	*p++ = 0xFC;
	*p++ = DEVICE_INFO;
	*p++ = OBJ_PACKET_ID;
	*p++ = r->packet_id;
	if (r->battery_ok) {
		*p++ = OBJ_BATTERY;
		*p++ = MIN(r->battery_level, 100);
	}
	if (r->sensor_ok) {
		int32_t c = r->temp_milli >= 0 ? (r->temp_milli + 5) / 10 : -((-r->temp_milli + 5) / 10);
		uint16_t h = (uint16_t)((CLAMP(r->rh_milli, 0, 100000) + 5) / 10);

		*p++ = OBJ_TEMP;
		sys_put_le16((uint16_t)(int16_t)CLAMP(c, -32768, 32767), p);
		p += 2;
		*p++ = OBJ_HUMIDITY;
		sys_put_le16(h, p);
		p += 2;
	}
	if (r->battery_ok) {
		*p++ = OBJ_VOLTAGE;
		sys_put_le16(r->battery_mv, p);
		p += 2;
	}
	*p++ = OBJ_POWER;
	*p++ = r->usb ? 1 : 0;
	service_len = (uint8_t)(p - service_data);
	wanted = true;
	ble_enable_then(start_broadcast);
}

void bthome_stop(void)
{
	wanted = false;
	if (broadcasting) {
		bt_le_adv_stop();
		broadcasting = false;
	}
}

int bthome_last_error(void)
{
	return last_error;
}
