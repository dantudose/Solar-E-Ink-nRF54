/* Solar E-Ink v2 (rev I): pins, buses and power control. Pins are described in common/dts. */
#ifndef BOARD_H
#define BOARD_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <zephyr/device.h>
#include <zephyr/drivers/gpio.h>

extern const struct device *const board_i2c;
extern const struct gpio_dt_spec board_epd_cs, board_epd_dc, board_epd_reset, board_epd_busy, board_fram_cs;

bool board_init(void);
bool board_usb_present(void);
uint8_t board_buttons(void);                /* bit 0..2 set while BTN0..2 is pressed */
/* Presses since the last call, one bit per button. A press counts once the button has been down for
 * 20 ms; one that begins and ends while the caller is busy (a display update) is not lost. A button
 * that is already down when the board starts does not count.
 */
uint8_t board_button_presses(void);
uint32_t board_button_held_ms(int button);  /* how long the button has been held down; 0 = it is up */
void board_button_inject(uint8_t mask);     /* bench: as if these buttons had been pressed */
int board_vbat_mv(int32_t *mv);             /* battery terminal voltage */
/* The solar charger: is its switch to the battery closed (BATT_CONN), and is its converter switching
 * (BATT_CHG, watched for up to 600 ms). It stops at its end-of-charge voltage. On battery it also reads
 * switching in the dark (measured 2026-12-11): the line does not show whether energy comes in.
 */
int board_charger(bool *connected, bool *switching);

/* Tell the wake timer we are done. On battery the 3.3 V rail drops and this never returns;
 * with USB plugged in the rail is held on and it returns.
 */
void board_power_down(void);

/* One chip-select frame at 8 MHz: send hdr, then data (if any), then read rx (if any) */
int board_spi(const struct gpio_dt_spec *cs, const uint8_t *hdr, size_t hdr_len,
	      const uint8_t *data, size_t data_len, uint8_t *rx, size_t rx_len);

/* FRAM (MB85RS256B, 32 KB) */
int fram_read(uint16_t addr, uint8_t *buf, size_t len);
int fram_write(uint16_t addr, const uint8_t *buf, size_t len);

#endif
