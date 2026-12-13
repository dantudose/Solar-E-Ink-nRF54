#include "rtc.h"
#include "board.h"
#include "timeutil.h"

#include <errno.h>
#include <zephyr/drivers/i2c.h>

#define RV3032      0x51
#define REG_CENTI   0x00        /* hundredths of a second, BCD; read together with the rest */
#define REG_SECONDS 0x01        /* seconds, minutes, hours, weekday, date, month, year: BCD */
#define REG_MINUTES 0x02
#define REG_ALARM   0x08        /* minutes, hours, date alarm; bit 7 set = that field is ignored */
#define REG_STATUS  0x0D        /* bit 3 AF (alarm), bit 1 PORF (power-on reset), bit 0 VLF (voltage low) */
#define REG_CTRL2   0x11        /* bit 3 AIE: alarm drives INT */
#define ALARM_BIT   0x08

static int bcd(uint8_t v)
{
	return (v >> 4) * 10 + (v & 0x0F);
}

static uint8_t to_bcd(int v)
{
	return (uint8_t)(((v / 10) << 4) | (v % 10));
}

int rtc_get_unix(uint32_t *t, bool *power_lost)
{
	uint8_t r[7], status;

	if (i2c_burst_read(board_i2c, RV3032, REG_SECONDS, r, sizeof(r)) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_STATUS, &status)) {
		return -EIO;
	}
	*t = unix_from_civil(2000 + bcd(r[6]), bcd(r[5] & 0x1F), bcd(r[4] & 0x3F), bcd(r[2] & 0x3F),
			     bcd(r[1] & 0x7F), bcd(r[0] & 0x7F));
	*power_lost = (status & 0x03) != 0;
	return 0;
}

int rtc_get_centi(uint32_t *t, uint8_t *centi, bool *power_lost)
{
	uint8_t r[8], status;           /* 100ths, seconds, minutes, hours, weekday, date, month, year */

	if (i2c_burst_read(board_i2c, RV3032, REG_CENTI, r, sizeof(r)) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_STATUS, &status)) {
		return -EIO;
	}
	*centi = (uint8_t)bcd(r[0]);
	*t = unix_from_civil(2000 + bcd(r[7]), bcd(r[6] & 0x1F), bcd(r[5] & 0x3F), bcd(r[3] & 0x3F),
			     bcd(r[2] & 0x7F), bcd(r[1] & 0x7F));
	*power_lost = (status & 0x03) != 0;
	return 0;
}

int rtc_set_unix(uint32_t t)
{
	struct civil c;
	uint8_t status;

	civil_from_unix(t, &c);
	const uint8_t r[7] = { to_bcd(c.sec), to_bcd(c.min), to_bcd(c.hour), (uint8_t)c.wday, to_bcd(c.day),
			       to_bcd(c.mon), to_bcd(c.year % 100) };

	if (i2c_burst_write(board_i2c, RV3032, REG_SECONDS, r, sizeof(r)) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_STATUS, &status) ||
	    i2c_reg_write_byte(board_i2c, RV3032, REG_STATUS, status & ~0x03)) {
		return -EIO;
	}
	return 0;
}

int rtc_alarm_off(void)
{
	uint8_t v;

	if (i2c_reg_read_byte(board_i2c, RV3032, REG_CTRL2, &v) ||
	    i2c_reg_write_byte(board_i2c, RV3032, REG_CTRL2, v & ~ALARM_BIT) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_STATUS, &v) ||
	    i2c_reg_write_byte(board_i2c, RV3032, REG_STATUS, v & ~ALARM_BIT)) {
		return -EIO;
	}
	return 0;
}

int rtc_alarm_arm_next_minute(void)
{
	uint8_t min, v;

	/* interrupt off and flag cleared first, as the manual asks, so INT cannot glitch */
	if (rtc_alarm_off() || i2c_reg_read_byte(board_i2c, RV3032, REG_MINUTES, &min)) {
		return -EIO;
	}
	int next = (bcd(min & 0x7F) + 1) % 60;
	const uint8_t alarm[3] = { to_bcd(next), 0x80, 0x80 };          /* minutes only: once an hour at most */

	if (i2c_burst_write(board_i2c, RV3032, REG_ALARM, alarm, sizeof(alarm)) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_CTRL2, &v) ||
	    i2c_reg_write_byte(board_i2c, RV3032, REG_CTRL2, v | ALARM_BIT)) {
		return -EIO;
	}
	return 0;
}

int rtc_alarm_state(bool *fired, bool *enabled, int *minute)
{
	uint8_t status, ctrl, min;

	if (i2c_reg_read_byte(board_i2c, RV3032, REG_STATUS, &status) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_CTRL2, &ctrl) ||
	    i2c_reg_read_byte(board_i2c, RV3032, REG_ALARM, &min)) {
		return -EIO;
	}
	*fired = (status & ALARM_BIT) != 0;
	*enabled = (ctrl & ALARM_BIT) != 0;
	*minute = bcd(min & 0x7F);
	return 0;
}
