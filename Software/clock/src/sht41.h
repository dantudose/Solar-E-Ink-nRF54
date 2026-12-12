/* SHT41 temperature / humidity sensor */
#ifndef SHT41_H
#define SHT41_H

#include <stdint.h>

/* One high-repeatability measurement: thousandths of a degree Celsius and of a percent RH */
int sht41_measure(int32_t *temp_milli, int32_t *rh_milli);

#endif
