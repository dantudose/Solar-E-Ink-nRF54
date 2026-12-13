/* The clock's readings as a BTHome v2 broadcast (https://bthome.io/format/), which Home Assistant's
 * BTHome integration picks up by itself: temperature, humidity, battery level and voltage, and
 * whether USB power is present. Unencrypted, sent at every minute update while the display refreshes.
 */
#ifndef BTHOME_H
#define BTHOME_H

#include <stdbool.h>
#include <stdint.h>

struct bthome_reading {
	uint8_t packet_id;              /* changes whenever the readings may have changed */
	bool battery_ok;
	uint8_t battery_level;          /* percent */
	uint16_t battery_mv;
	bool sensor_ok;
	int32_t temp_milli;             /* thousandths of a degree Celsius */
	int32_t rh_milli;               /* thousandths of a percent */
	bool usb;
};

/* Start broadcasting these readings (replacing any earlier ones). Returns at once; on battery the
 * broadcast lasts until the power goes, on USB until the next call or bthome_stop().
 */
void bthome_send(const struct bthome_reading *r);
void bthome_stop(void);
int bthome_last_error(void);            /* of the last attempt to start the broadcast, 0 if it worked */

#endif
