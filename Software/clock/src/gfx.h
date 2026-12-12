/* Drawing into a 400 x 300, 1-bit frame (1 = white, 0 = black), in black unless gfx_ink(0) is set.
 * The algorithms and the font format are those of the Adafruit GFX library (BSD licence).
 */
#ifndef GFX_H
#define GFX_H

#include <stdint.h>
#include "gfxfont.h"

void gfx_target(uint8_t *frame);                /* frame to draw into (ink: black); gfx_clear() makes it white */
void gfx_ink(int black);                        /* 1 = draw in black, 0 = draw in white */
void gfx_clear(void);
void gfx_pixel(int x, int y);
void gfx_hline(int x, int y, int w);
void gfx_vline(int x, int y, int h);
void gfx_fill_rect(int x, int y, int w, int h);
void gfx_line(int x0, int y0, int x1, int y1);
void gfx_circle(int x0, int y0, int r);
void gfx_fill_circle(int x0, int y0, int r);
void gfx_round_rect(int x, int y, int w, int h, int r);
void gfx_fill_round_rect(int x, int y, int w, int h, int r);
void gfx_bitmap(int x, int y, const uint8_t *bitmap, int w, int h);

void gfx_font(const GFXfont *font);
void gfx_cursor(int x, int baseline);
int gfx_cursor_x(void);
void gfx_print(const char *text);
void gfx_text_bounds(const char *text, int *left, int *top, int *width, int *height);  /* from cursor 0, 0 */
int gfx_text_width(const char *text);           /* cursor advance: does not depend on the glyphs' ink */

#endif
