/* Bluetooth LE on, shared by phone setup (phone.c) and the BTHome broadcast (bthome.c).
 * Bluetooth is started once per wake and only when one of them needs it.
 */
#ifndef BLE_H
#define BLE_H

int ble_enable(void);                           /* blocking: 0 once Bluetooth is up, or an error */
/* Returns at once; ready() runs once Bluetooth is up: right here if it already is, otherwise from
 * the system workqueue while the caller goes on (the display update, for the broadcast).
 */
void ble_enable_then(void (*ready)(void));
const char *ble_name(void);                     /* "Solar E-Ink XXXX", the same for both */

#endif
