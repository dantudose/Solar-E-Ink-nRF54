/* RV-3032-C7 real-time clock, kept in UTC */
#ifndef RTC_H
#define RTC_H

#include <stdbool.h>
#include <stdint.h>

/* power_lost: the RTC has lost its supply since the time was last set (its time is not valid) */
int rtc_get_unix(uint32_t *t, bool *power_lost);
/* The same with the hundredths of a second (the RV-3032 counts them), for measuring intervals */
int rtc_get_centi(uint32_t *t, uint8_t *centi, bool *power_lost);
int rtc_set_unix(uint32_t t);

/* Minute alarm. While the alarm flag is set the RTC's INT output is low; its falling edge wakes the
 * board through the pulse circuit into the wake timer's manual-wake input.
 */
int rtc_alarm_arm_next_minute(void);    /* clear the flag, alarm at the next minute rollover */
int rtc_alarm_off(void);                /* no alarm, flag cleared, INT released */
int rtc_alarm_state(bool *fired, bool *enabled, int *minute);

#endif
