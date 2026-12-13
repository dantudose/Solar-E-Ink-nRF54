/* A made-up week of readings, for looking at the graphs: on the bench (console "Hdemo") and in the
 * pictures made on the computer (tools/ui_preview.sh). Never stored unless asked for.
 */
#ifndef HISTORY_DEMO_H
#define HISTORY_DEMO_H

#include "history.h"

/* Up to max entries, one every five minutes, the last at `end` (UTC). Returns how many. */
int history_demo(uint32_t end, int tz_std_hours, int dst_rule, struct history_entry *out, int max);

#endif
