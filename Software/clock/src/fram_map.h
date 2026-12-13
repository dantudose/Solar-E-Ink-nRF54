/* Who owns which part of the FRAM (MB85RS256B, 32 KB). Every FRAM address the clock uses comes from
 * here, and history.c stops the build if two parts overlap or one runs past the end.
 *
 * The bring-up firmware (uart_test) keeps its own data in 0x0000-0x1FFF, inside the frame: the clock
 * finds the frame's checksum wrong after it and redraws in full. It never writes from 0x3B00 on
 * (its whole-memory test puts every byte back as it found it).
 */
#ifndef FRAM_MAP_H
#define FRAM_MAP_H

#define FRAM_SIZE               0x8000U

#define FRAM_FRAME_AT           0x0000U /* what the panel shows, EPD_BYTES (15000) */
#define FRAM_STATE_AT           0x3B00U /* settings and statistics (struct ui_state), room up to the next */
#define FRAM_HISTORY_HEADER_AT  0x3C00U /* the history's header, two copies */
#define FRAM_HISTORY_HEADER_END 0x4000U /* 0x3C40-0x3FFF: spare */
#define FRAM_HISTORY_AT         0x4000U /* the readings, HISTORY_CAPACITY entries, to the end of the FRAM */

#endif
