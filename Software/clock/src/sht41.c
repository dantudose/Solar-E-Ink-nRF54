#include "sht41.h"
#include "board.h"

#include <errno.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/kernel.h>

#define SHT41 0x44

static uint8_t crc8(const uint8_t *d)           /* Sensirion: polynomial 0x31, start 0xFF, 2 bytes */
{
	uint8_t crc = 0xFF;

	for (int i = 0; i < 2; i++) {
		crc ^= d[i];
		for (int b = 0; b < 8; b++) {
			crc = (crc & 0x80) ? (uint8_t)((crc << 1) ^ 0x31) : (uint8_t)(crc << 1);
		}
	}
	return crc;
}

int sht41_measure(int32_t *temp_milli, int32_t *rh_milli)
{
	const uint8_t measure = 0xFD;           /* high repeatability, 8.3 ms at most */
	uint8_t rx[6];

	if (i2c_write(board_i2c, &measure, 1, SHT41)) {
		return -EIO;
	}
	k_msleep(10);
	if (i2c_read(board_i2c, rx, sizeof(rx), SHT41)) {
		return -EIO;
	}
	if (crc8(&rx[0]) != rx[2] || crc8(&rx[3]) != rx[5]) {
		return -EBADMSG;
	}
	*temp_milli = -45000 + (int32_t)((175000LL * (rx[0] << 8 | rx[1])) / 65535);
	*rh_milli = -6000 + (int32_t)((125000LL * (rx[3] << 8 | rx[4])) / 65535);
	return 0;
}
