/* Adafruit GFX font structures (same layout as Adafruit-GFX-Library's gfxfont.h) */
#ifndef GFXFONT_H
#define GFXFONT_H

#include <stdint.h>

typedef struct {
	uint16_t bitmapOffset;  /* offset of the glyph's bits in the font bitmap */
	uint8_t width;          /* bitmap size in pixels */
	uint8_t height;
	uint8_t xAdvance;       /* cursor advance */
	int8_t xOffset;         /* from the cursor to the bitmap's upper left corner */
	int8_t yOffset;
} GFXglyph;

typedef struct {
	uint8_t *bitmap;        /* glyph bits, packed without row padding */
	GFXglyph *glyph;
	uint16_t first;         /* first and last character code */
	uint16_t last;
	uint8_t yAdvance;
} GFXfont;

#endif
