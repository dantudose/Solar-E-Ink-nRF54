#include "gfx.h"
#include "epd.h"

#include <stdlib.h>
#include <string.h>

static uint8_t *fb;
static const GFXfont *font;
static int cur_x, cur_y;
static int ink = 1;

void gfx_target(uint8_t *frame)
{
	fb = frame;
	ink = 1;
}

void gfx_ink(int black)
{
	ink = black;
}

void gfx_clear(void)
{
	memset(fb, 0xFF, EPD_BYTES);
}

void gfx_pixel(int x, int y)
{
	if (x >= 0 && x < EPD_W && y >= 0 && y < EPD_H_PX) {
		if (ink) {
			fb[y * (EPD_W / 8) + x / 8] &= (uint8_t)~(0x80 >> (x % 8));
		} else {
			fb[y * (EPD_W / 8) + x / 8] |= (uint8_t)(0x80 >> (x % 8));
		}
	}
}

void gfx_hline(int x, int y, int w)
{
	for (int i = 0; i < w; i++) {
		gfx_pixel(x + i, y);
	}
}

void gfx_vline(int x, int y, int h)
{
	for (int i = 0; i < h; i++) {
		gfx_pixel(x, y + i);
	}
}

void gfx_fill_rect(int x, int y, int w, int h)
{
	for (int i = 0; i < h; i++) {
		gfx_hline(x, y + i, w);
	}
}

void gfx_line(int x0, int y0, int x1, int y1)
{
	int steep = abs(y1 - y0) > abs(x1 - x0);
	int t;

	if (steep) {
		t = x0; x0 = y0; y0 = t;
		t = x1; x1 = y1; y1 = t;
	}
	if (x0 > x1) {
		t = x0; x0 = x1; x1 = t;
		t = y0; y0 = y1; y1 = t;
	}
	int dx = x1 - x0, dy = abs(y1 - y0), err = dx / 2, ystep = y0 < y1 ? 1 : -1;

	for (; x0 <= x1; x0++) {
		if (steep) {
			gfx_pixel(y0, x0);
		} else {
			gfx_pixel(x0, y0);
		}
		err -= dy;
		if (err < 0) {
			y0 += ystep;
			err += dx;
		}
	}
}

void gfx_circle(int x0, int y0, int r)
{
	int f = 1 - r, ddx = 1, ddy = -2 * r, x = 0, y = r;

	gfx_pixel(x0, y0 + r);
	gfx_pixel(x0, y0 - r);
	gfx_pixel(x0 + r, y0);
	gfx_pixel(x0 - r, y0);
	while (x < y) {
		if (f >= 0) {
			y--;
			ddy += 2;
			f += ddy;
		}
		x++;
		ddx += 2;
		f += ddx;
		gfx_pixel(x0 + x, y0 + y);
		gfx_pixel(x0 - x, y0 + y);
		gfx_pixel(x0 + x, y0 - y);
		gfx_pixel(x0 - x, y0 - y);
		gfx_pixel(x0 + y, y0 + x);
		gfx_pixel(x0 - y, y0 + x);
		gfx_pixel(x0 + y, y0 - x);
		gfx_pixel(x0 - y, y0 - x);
	}
}

/* quarter-circle outline: corner bits 1 = top left, 2 = top right, 4 = bottom right, 8 = bottom left */
static void circle_helper(int x0, int y0, int r, int corner)
{
	int f = 1 - r, ddx = 1, ddy = -2 * r, x = 0, y = r;

	while (x < y) {
		if (f >= 0) {
			y--;
			ddy += 2;
			f += ddy;
		}
		x++;
		ddx += 2;
		f += ddx;
		if (corner & 4) {
			gfx_pixel(x0 + x, y0 + y);
			gfx_pixel(x0 + y, y0 + x);
		}
		if (corner & 2) {
			gfx_pixel(x0 + x, y0 - y);
			gfx_pixel(x0 + y, y0 - x);
		}
		if (corner & 8) {
			gfx_pixel(x0 - y, y0 + x);
			gfx_pixel(x0 - x, y0 + y);
		}
		if (corner & 1) {
			gfx_pixel(x0 - y, y0 - x);
			gfx_pixel(x0 - x, y0 - y);
		}
	}
}

void gfx_fill_circle(int x0, int y0, int r)
{
	int f = 1 - r, ddx = 1, ddy = -2 * r, x = 0, y = r, px = x, py = y;

	gfx_vline(x0, y0 - r, 2 * r + 1);
	while (x < y) {
		if (f >= 0) {
			y--;
			ddy += 2;
			f += ddy;
		}
		x++;
		ddx += 2;
		f += ddx;
		if (x < (y + 1)) {
			gfx_vline(x0 + x, y0 - y, 2 * y + 1);
			gfx_vline(x0 - x, y0 - y, 2 * y + 1);
		}
		if (y != py) {
			gfx_vline(x0 + py, y0 - px, 2 * px + 1);
			gfx_vline(x0 - py, y0 - px, 2 * px + 1);
			py = y;
		}
		px = x;
	}
}

void gfx_round_rect(int x, int y, int w, int h, int r)
{
	int max_r = ((w < h) ? w : h) / 2;

	if (r > max_r) {
		r = max_r;
	}
	gfx_hline(x + r, y, w - 2 * r);
	gfx_hline(x + r, y + h - 1, w - 2 * r);
	gfx_vline(x, y + r, h - 2 * r);
	gfx_vline(x + w - 1, y + r, h - 2 * r);
	circle_helper(x + r, y + r, r, 1);
	circle_helper(x + w - r - 1, y + r, r, 2);
	circle_helper(x + w - r - 1, y + h - r - 1, r, 4);
	circle_helper(x + r, y + h - r - 1, r, 8);
}

void gfx_fill_round_rect(int x, int y, int w, int h, int r)
{
	int max_r = ((w < h) ? w : h) / 2;

	if (r > max_r) {
		r = max_r;
	}
	for (int j = 0; j < h; j++) {
		int k = j < r ? j : (j >= h - r ? h - 1 - j : r);       /* row inside a corner band, or r */
		int inset = 0;

		/* first column whose pixel centre is inside the corner circle (in half pixels) */
		while (k < r && inset < r &&
		       (2 * (r - inset) - 1) * (2 * (r - inset) - 1) + (2 * (r - k) - 1) * (2 * (r - k) - 1) > 4 * r * r) {
			inset++;
		}
		gfx_hline(x + inset, y + j, w - 2 * inset);
	}
}

void gfx_bitmap(int x, int y, const uint8_t *bitmap, int w, int h)
{
	int row_bytes = (w + 7) / 8;
	uint8_t b = 0;

	for (int j = 0; j < h; j++) {
		for (int i = 0; i < w; i++) {
			if (i & 7) {
				b <<= 1;
			} else {
				b = bitmap[j * row_bytes + i / 8];
			}
			if (b & 0x80) {
				gfx_pixel(x + i, y + j);
			}
		}
	}
}

void gfx_font(const GFXfont *f)
{
	font = f;
}

void gfx_cursor(int x, int baseline)
{
	cur_x = x;
	cur_y = baseline;
}

int gfx_cursor_x(void)
{
	return cur_x;
}

void gfx_print(const char *text)
{
	for (const unsigned char *p = (const unsigned char *)text; *p; p++) {
		if (*p < font->first || *p > font->last) {
			continue;
		}
		const GFXglyph *g = &font->glyph[*p - font->first];
		const uint8_t *bits = &font->bitmap[g->bitmapOffset];
		uint8_t b = 0;
		int bit = 0;

		for (int yy = 0; yy < g->height; yy++) {
			for (int xx = 0; xx < g->width; xx++) {
				if (!(bit++ & 7)) {
					b = *bits++;
				}
				if (b & 0x80) {
					gfx_pixel(cur_x + g->xOffset + xx, cur_y + g->yOffset + yy);
				}
				b <<= 1;
			}
		}
		cur_x += g->xAdvance;
	}
}

void gfx_text_bounds(const char *text, int *left, int *top, int *width, int *height)
{
	int x = 0, minx = 0x7FFF, miny = 0x7FFF, maxx = -1, maxy = -1;

	for (const unsigned char *p = (const unsigned char *)text; *p; p++) {
		if (*p < font->first || *p > font->last) {
			continue;
		}
		const GFXglyph *g = &font->glyph[*p - font->first];
		int x1 = x + g->xOffset, y1 = g->yOffset, x2 = x1 + g->width - 1, y2 = y1 + g->height - 1;

		minx = (x1 < minx) ? x1 : minx;
		miny = (y1 < miny) ? y1 : miny;
		maxx = (x2 > maxx) ? x2 : maxx;
		maxy = (y2 > maxy) ? y2 : maxy;
		x += g->xAdvance;
	}
	*left = *top = *width = *height = 0;
	if (maxx >= minx) {
		*left = minx;
		*width = maxx - minx + 1;
	}
	if (maxy >= miny) {
		*top = miny;
		*height = maxy - miny + 1;
	}
}

int gfx_text_width(const char *text)
{
	int w = 0;

	for (const unsigned char *p = (const unsigned char *)text; *p; p++) {
		if (*p >= font->first && *p <= font->last) {
			w += font->glyph[*p - font->first].xAdvance;
		}
	}
	return w;
}
