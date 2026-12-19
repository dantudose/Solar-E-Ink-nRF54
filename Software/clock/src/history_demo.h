/* A made-up week of readings, for looking at the graphs: on the bench (console "Hdemo") and in the
 * pictures made on the computer (tools/ui_preview.sh). Never stored unless asked for.
 */
#ifndef HISTORY_DEMO_H
#define HISTORY_DEMO_H

#include <stdbool.h>
#include "archive.h"
#include "history.h"

/* Up to max entries, one every five minutes, the last at `end` (UTC). Returns how many. */
int history_demo(uint32_t end, int tz_std_hours, int dst_rule, struct history_entry *out, int max);

/* A made-up year of hours, for the graphs over 30 days and a year (console Ademo, and the pictures): hour i
 * of n, the last of them ending at `end` (UTC, a whole hour). False for an hour the made-up clock was off.
 */
bool archive_demo(uint32_t end, int i, int n, int tz_std_hours, int dst_rule, struct archive_hour *out);

#endif
