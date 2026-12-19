/*
 * Solar E-Ink v2: replace the MCUboot bootloader over USB, without a J-Link.
 *
 * The bootloader cannot replace itself through its own USB update, so this program is installed as the
 * application (tools/usb_flash.py), carries the new bootloader inside it (src/new_bootloader.h) and
 * writes it to the bootloader partition (0x0 - 0x10000). tools/update_bootloader.py drives it.
 *
 * The board must never be left with nothing to start. There are two ways to get there.
 *
 * 1. The new bootloader differs from the installed one inside one 16-byte flash line (a changed setting,
 *    a few patched instructions, the pointer to the signing key), plus, if needed, in the blank space past
 *    the end of either bootloader's contents (where a new signing key goes). The blank space nothing refers
 *    to is written first, then the one line in one write: the partition holds a complete bootloader, the old
 *    or the new one, at every moment.
 *
 *      backup    copy the current bootloader into the unused second application slot
 *      rehearse  make the same change in that copy, check that the copy then equals the new
 *                bootloader exactly, and change it back
 *      patch     make the change in the bootloader partition and compare all 64 KB
 *      unpatch   change it back to the backup's contents
 *
 * 2. Anything else: the staged update below. NOT YET RUN ON A BOARD (2026-12-11): the first bootloader
 *    change needed only way 1. tools/update_bootloader.py does not use it.
 *
 *   backup      copy the current bootloader into the unused second application slot
 *   trampoline  point the processor's reset vector (flash word at 0x4) at THIS program. From here on
 *               a reset starts this program directly, whatever the bootloader partition contains.
 *   body        write the new bootloader, everything except the first two words
 *   trial       reset, and jump into the new bootloader before anything else has been started. It is
 *               tested both ways: USB recovery (BOOT held low) and a normal start of the application.
 *               If it hangs, the next reset is back in this program.
 *   commit      write the new bootloader's own first two words: the reset vector now points to it
 *   restore     at any point: put the backup back
 *
 * The only moments at which a power cut could leave an unusable reset vector are the two single-word
 * writes (trampoline, commit). All writes need USB power.
 *
 * On battery this program does nothing and powers the board down again.
 */
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/flash.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/init.h>
#include <zephyr/linker/linker-defs.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/crc.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/reboot.h>
#include <hal/nrf_clock.h>
#include <hal/nrf_grtc.h>
#include <hal/nrf_power.h>
#include <hal/nrf_reset.h>
#include <hal/nrf_timer.h>
#include <haly/nrfy_grtc.h>
#include <cmsis_core.h>
#include <string.h>

#include "new_bootloader.h"

#define BL_SIZE      0x10000U           /* bootloader partition, common/pm_static.yml */
#define APP_START    0x10800U
#define APP_END      0xBA000U
#define BACKUP_ADDR  0x100000U          /* inside the second application slot (0xBA000 - 0x164000), unused */
#define BACKUP_INFO  (BACKUP_ADDR + BL_SIZE)
#define BACKUP_MAGIC 0x50554B42U        /* "BKUP" */
#define PROBE_ADDR   0xFFF0U            /* unused end of the bootloader partition */

/* Retained register (survives a software reset): what the next start has to do, or what happened */
#define FLAG_REG        1
#define FLAG_TRY_OLD    0xB0            /* jump into the bootloader that is saved in the backup */
#define FLAG_TRY_NEW    0xB1            /* jump into the new bootloader */
#define FLAG_JUMPED_OLD 0xC0
#define FLAG_JUMPED_NEW 0xC1
#define FLAG_PASSED     0xD1            /* the new bootloader has started this program */
#define FLAG_REFUSED    0xE0            /* the partition did not hold the bootloader that was to be tried */

BUILD_ASSERT(NEW_BL_LEN < PROBE_ADDR);

struct backup_info {
	uint32_t magic;
	uint32_t crc;
};

enum source { SRC_NEW, SRC_BACKUP, SRC_PARTITION };

static const struct device *const flash = DEVICE_DT_GET(DT_CHOSEN(zephyr_flash_controller));
static const struct device *const console = DEVICE_DT_GET(DT_CHOSEN(zephyr_console));
static const struct gpio_dt_spec usb_det = GPIO_DT_SPEC_GET(DT_PATH(zephyr_user), usb_det_gpios);
static const struct gpio_dt_spec tpl_done = GPIO_DT_SPEC_GET(DT_PATH(zephyr_user), tpl_done_gpios);

static uint8_t page_a[4096], page_b[4096];

/* ---------------------------------------------------------------- jump into a bootloader at reset time */

/* An address in flash as a pointer the compiler knows nothing about (the partition starts at 0) */
static inline const uint8_t *flash_ptr(uint32_t addr)
{
	__asm__ volatile("" : "+r"(addr));
	return (const uint8_t *)addr;
}

/* As MCUboot hands over to an application: main stack, no stack limits, privileged thread mode */
static FUNC_NORETURN void jump(uint32_t sp, uint32_t pc)
{
	__asm__ volatile(
		"cpsid i\n"
		"movs r2, #0\n"
		"msr PSPLIM, r2\n"
		"msr MSPLIM, r2\n"
		"msr MSP, %[sp]\n"
		"msr CONTROL, r2\n"
		"isb\n"
		"bx %[pc]\n"
		: : [sp] "r" (sp), [pc] "r" (pc) : "r2", "cc");
	CODE_UNREACHABLE;
}

/* Runs before the kernel, the clocks and every driver: the bootloader finds the chip as after a reset */
static int early_jump(void)
{
	uint32_t flag = nrf_power_gpregret_get(NRF_POWER, FLAG_REG);
	const uint8_t *image;

	if (flag == FLAG_TRY_NEW) {
		image = new_bootloader;
	} else if (flag == FLAG_TRY_OLD) {
		image = flash_ptr(BACKUP_ADDR);
	} else {
		return 0;
	}
	if (memcmp(flash_ptr(8), image + 8, BL_SIZE - 8) != 0) {
		nrf_power_gpregret_set(NRF_POWER, FLAG_REG, FLAG_REFUSED);
		return 0;
	}
	nrf_power_gpregret_set(NRF_POWER, FLAG_REG, flag == FLAG_TRY_NEW ? FLAG_JUMPED_NEW : FLAG_JUMPED_OLD);
	nrf_reset_resetreas_clear(NRF_RESET, 0xFFFFFFFF);
	SCB->VTOR = 0;
	jump(sys_get_le32(image), sys_get_le32(image + 4));
}
SYS_INIT(early_jump, EARLY, 0);

/* ---------------------------------------------------------------- flash helpers */

static uint32_t own_sp(void)
{
	return sys_get_le32((const uint8_t *)_vector_start);
}

static uint32_t own_reset(void)
{
	return sys_get_le32((const uint8_t *)_vector_start + 4);
}

static bool vectors_sane(uint32_t sp, uint32_t reset, uint32_t lo, uint32_t hi)
{
	return sp > 0x20000000U && sp <= 0x20040000U && (sp & 3U) == 0 && (reset & 1U) != 0 &&
	       reset >= lo && reset < hi;
}

static int src_read(enum source s, uint32_t off, uint8_t *buf, uint32_t n)
{
	switch (s) {
	case SRC_NEW:
		memcpy(buf, new_bootloader + off, n);
		return 0;
	case SRC_BACKUP:
		return flash_read(flash, BACKUP_ADDR + off, buf, n);
	default:
		return flash_read(flash, off, buf, n);
	}
}

/* Is flash [dst + from, dst + to) equal to the source's bytes [from, to)? */
static bool same(uint32_t dst, enum source s, uint32_t from, uint32_t to)
{
	for (uint32_t off = from; off < to; ) {
		uint32_t n = MIN(sizeof(page_a) - (off % sizeof(page_a)), to - off);

		if (flash_read(flash, dst + off, page_a, n) || src_read(s, off, page_b, n) ||
		    memcmp(page_a, page_b, n) != 0) {
			return false;
		}
		off += n;
	}
	return true;
}

/* Write the source's bytes [from, to) to flash at dst + from, then compare */
static int copy(uint32_t dst, enum source s, uint32_t from, uint32_t to)
{
	for (uint32_t off = from; off < to; ) {
		uint32_t n = MIN(sizeof(page_b) - (off % sizeof(page_b)), to - off);
		int err = src_read(s, off, page_b, n);

		if (err == 0) {
			err = flash_write(flash, dst + off, page_b, n);
		}
		if (err) {
			return err;
		}
		off += n;
	}
	return same(dst, s, from, to) ? 0 : -EIO;
}

/* How many of the 64 KB at dst differ from the source, and where the first and last differences are */
static uint32_t diff_count(uint32_t dst, enum source s, uint32_t *first, uint32_t *last)
{
	uint32_t count = 0;

	*first = *last = 0;
	for (uint32_t off = 0; off < BL_SIZE; off += sizeof(page_a)) {
		if (flash_read(flash, dst + off, page_a, sizeof(page_a)) || src_read(s, off, page_b, sizeof(page_b))) {
			return UINT32_MAX;
		}
		for (uint32_t i = 0; i < sizeof(page_a); i++) {
			if (page_a[i] != page_b[i]) {
				if (count++ == 0) {
					*first = off + i;
				}
				*last = off + i;
			}
		}
	}
	return count;
}

static uint32_t flash_crc(uint32_t addr, uint32_t len)
{
	uint32_t crc = 0;

	for (uint32_t off = 0; off < len; off += sizeof(page_a)) {
		uint32_t n = MIN(sizeof(page_a), len - off);

		if (flash_read(flash, addr + off, page_a, n)) {
			return 0;
		}
		crc = crc32_ieee_update(crc, page_a, n);
	}
	return crc;
}

static bool backup_valid(void)
{
	struct backup_info info;

	return flash_read(flash, BACKUP_INFO, &info, sizeof(info)) == 0 && info.magic == BACKUP_MAGIC &&
	       flash_crc(BACKUP_ADDR, BL_SIZE) == info.crc;
}

static uint32_t partition_word(uint32_t off)
{
	uint8_t b[4] = { 0 };

	flash_read(flash, off, b, sizeof(b));
	return sys_get_le32(b);
}

static bool trampoline_in_place(void)
{
	return partition_word(4) == own_reset();
}

static bool usb_present(void)
{
	return gpio_pin_get_dt(&usb_det) == 1;
}

/* ---------------------------------------------------------------- console */

static uint8_t rx_buf[64];
static volatile uint8_t rx_head, rx_tail;

static void uart_isr(const struct device *dev, void *user)
{
	uint8_t c;

	ARG_UNUSED(user);
	while (uart_irq_update(dev) && uart_irq_rx_ready(dev)) {
		if (uart_fifo_read(dev, &c, 1) == 1) {
			uint8_t next = (rx_head + 1) % sizeof(rx_buf);

			if (next != rx_tail) {
				rx_buf[rx_head] = c;
				rx_head = next;
			}
		}
	}
}

static int console_getc(void)
{
	if (rx_tail == rx_head) {
		return -1;
	}
	uint8_t c = rx_buf[rx_tail];

	rx_tail = (rx_tail + 1) % sizeof(rx_buf);
	return c;
}

static void status(const char *via, uint32_t reas)
{
	bool backup = backup_valid();
	const char *body = same(0, SRC_NEW, 8, BL_SIZE) ? "new" :
			   (backup && same(0, SRC_BACKUP, 8, BL_SIZE)) ? "old" : "other";
	const char *vectors = trampoline_in_place() ? "updater" :
			      same(0, SRC_NEW, 0, 8) ? "new" :
			      (backup && same(0, SRC_BACKUP, 0, 8)) ? "old" : "other";

	uint32_t first, last, diff = diff_count(0, SRC_NEW, &first, &last);

	printk("BLUPD v1 via=%s resetreas=%08x flag=%02x usb=%d diff=%u first=%x last=%x vectors=%s body=%s backup=%s "
	       "word0=%08x word1=%08x own_sp=%08x own_reset=%08x partition_crc=%08x new_crc=%08x new_len=%u "
	       "uptime=%u\n",
	       via, reas, nrf_power_gpregret_get(NRF_POWER, FLAG_REG), usb_present(), diff, first, last, vectors, body,
	       backup ? "ok" : "none", partition_word(0), partition_word(4), own_sp(), own_reset(),
	       flash_crc(0, BL_SIZE), NEW_BL_CRC32, NEW_BL_LEN, k_uptime_get_32());
}

/* ---------------------------------------------------------------- the steps */

static void reset_now(void)
{
	k_msleep(30);                   /* let the last characters leave the UART */
	sys_reboot(SYS_REBOOT_COLD);
}

static void cmd_probe(void)
{
	static const uint8_t pattern[4] = { 0xA5, 0x5A, 0xC3, 0x3C }, blank[4] = { 0xFF, 0xFF, 0xFF, 0xFF };
	uint8_t got[4];

	if (flash_read(flash, PROBE_ADDR, got, 4) || memcmp(got, blank, 4) != 0) {
		printk("ERR probe: 0x%x is not blank\n", PROBE_ADDR);
		return;
	}
	int err = flash_write(flash, PROBE_ADDR, pattern, 4);
	bool written = err == 0 && flash_read(flash, PROBE_ADDR, got, 4) == 0 && memcmp(got, pattern, 4) == 0;

	err = flash_write(flash, PROBE_ADDR, blank, 4);
	bool blanked = err == 0 && flash_read(flash, PROBE_ADDR, got, 4) == 0 && memcmp(got, blank, 4) == 0;

	printk("%s probe: bootloader partition write %s, blank again %s\n", written && blanked ? "OK" : "ERR",
	       written ? "works" : "FAILED", blanked ? "yes" : "NO");
}

static void cmd_backup(void)
{
	if (backup_valid()) {
		printk("OK backup: already there, crc %08x\n", flash_crc(BACKUP_ADDR, BL_SIZE));
		return;
	}
	if (trampoline_in_place()) {
		printk("ERR backup: the partition does not hold a complete bootloader\n");
		return;
	}
	uint32_t t0 = k_uptime_get_32();
	int err = copy(BACKUP_ADDR, SRC_PARTITION, 0, BL_SIZE);
	struct backup_info info = { BACKUP_MAGIC, flash_crc(0, BL_SIZE) };

	if (err == 0) {
		err = flash_write(flash, BACKUP_INFO, &info, sizeof(info));
	}
	if (err || !backup_valid()) {
		printk("ERR backup: %d\n", err);
		return;
	}
	printk("OK backup: 64 KB copied and compared in %u ms, crc %08x\n", k_uptime_get_32() - t0, info.crc);
}

/* One past the last byte that is not 0xFF, in the 64 KB at dst or in the source: where that bootloader's
 * contents end. Nothing in a bootloader refers to the blank space after its end.
 */
static uint32_t content_end(uint32_t dst, enum source s, bool of_source)
{
	uint8_t line[16];

	for (uint32_t off = BL_SIZE; off > 0; off -= sizeof(line)) {
		int err = of_source ? src_read(s, off - sizeof(line), line, sizeof(line)) :
				      flash_read(flash, dst + off - sizeof(line), line, sizeof(line));

		if (err) {
			return BL_SIZE;
		}
		for (uint32_t i = sizeof(line); i > 0; i--) {
			if (line[i - 1] != 0xFF) {
				return off - sizeof(line) + i;
			}
		}
	}
	return 0;
}

/* Give one 16-byte line at dst the source's contents: the bytes that differ, in one write */
static int write_line(uint32_t dst, enum source s, uint32_t line, bool show, const char *what)
{
	uint8_t old[16], new[16];
	uint32_t first = 0, last = 15;
	int err = flash_read(flash, dst + line, old, 16);

	err = err ? err : src_read(s, line, new, 16);
	if (err) {
		return err;
	}
	while (first < 16 && old[first] == new[first]) {
		first++;
	}
	if (first == 16) {
		return 0;
	}
	while (old[last] == new[last]) {
		last--;
	}
	err = flash_write(flash, dst + line + first, new + first, last - first + 1);
	if (show) {
		printk("info %s: %u bytes at 0x%x: ", what, last - first + 1, dst + line + first);
		for (uint32_t i = first; i <= last; i++) {
			printk("%02x", old[i]);
		}
		printk(" -> ");
		for (uint32_t i = first; i <= last; i++) {
			printk("%02x", new[i]);
		}
		printk(", result %d\n", err);
	}
	return err;
}

/* Make the 64 KB at dst equal to the source so that it holds a complete bootloader, the old or the new one,
 * at every moment. The RRAM controller writes 16-byte lines, so one write inside one line is a single step.
 *   1. lines past the end of the old bootloader's contents get the new contents: the old one does not
 *      refer to them (a new signing key, for example)
 *   2. at most one other line, outside the vector table, changes in one write: from then on the new
 *      bootloader runs (a changed setting, a few patched instructions, the pointer to the new key)
 *   3. lines past the end of the new bootloader's contents are blanked: the new one does not refer to them
 * Anything else is refused before the first write.
 */
static int patch_lines(uint32_t dst, enum source s, const char *what)
{
	uint32_t old_end = content_end(dst, s, false), new_end = content_end(dst, s, true);
	uint32_t live = UINT32_MAX, before = 0, after = 0, others = 0;
	uint8_t a[16], b[16];
	int err = 0;

	for (uint32_t line = 0; line < BL_SIZE; line += 16) {
		if (flash_read(flash, dst + line, a, 16) || src_read(s, line, b, 16)) {
			return -EIO;
		}
		if (memcmp(a, b, 16) == 0) {
			continue;
		}
		if (line >= old_end) {
			before++;
		} else if (line >= new_end) {
			after++;
		} else if (live == UINT32_MAX && line >= 16) {
			live = line;
		} else {
			others++;
		}
	}
	if (others) {
		printk("info %s: refused: more than one line of the running bootloader differs, or its vector table: "
		       "only one line is changed in place\n", what);
		return -EINVAL;
	}
	if (before + after == 0 && live == UINT32_MAX) {
		printk("info %s: nothing to change\n", what);
		return 0;
	}
	for (uint32_t line = ROUND_UP(old_end, 16); line < BL_SIZE && err == 0; line += 16) {
		err = write_line(dst, s, line, false, what);
	}
	if (before) {
		printk("info %s: %u line(s) past the end of the old contents (0x%x) written, result %d\n", what, before,
		       dst + old_end, err);
	}
	if (err == 0 && live != UINT32_MAX) {
		err = write_line(dst, s, live, true, what);
	}
	for (uint32_t line = ROUND_UP(new_end, 16); line < BL_SIZE && err == 0 && after; line += 16) {
		err = write_line(dst, s, line, false, what);
	}
	if (after) {
		printk("info %s: %u line(s) past the end of the new contents (0x%x) blanked, result %d\n", what, after,
		       dst + new_end, err);
	}
	if (err == 0 && !same(dst, s, 0, BL_SIZE)) {
		err = -EIO;
	}
	printk("info %s: result %d, crc %08x\n", what, err, flash_crc(dst, BL_SIZE));
	return err;
}

static void cmd_rehearse(void)
{
	if (!backup_valid() || !same(0, SRC_BACKUP, 0, BL_SIZE)) {
		printk("ERR rehearse: needs the untouched bootloader and its backup\n");
		return;
	}
	/* in the copy: old -> new, compare with the new bootloader; then back, compare with the partition */
	if (patch_lines(BACKUP_ADDR, SRC_NEW, "rehearse-change") == 0 && flash_crc(BACKUP_ADDR, BL_SIZE) == NEW_BL_CRC32 &&
	    patch_lines(BACKUP_ADDR, SRC_PARTITION, "rehearse-undo") == 0 && backup_valid()) {
		printk("OK rehearse\n");
	} else {
		printk("ERR rehearse\n");
	}
}

static void cmd_patch(void)
{
	uint32_t first, last;

	if (diff_count(0, SRC_NEW, &first, &last) != 0 && (!backup_valid() || !same(0, SRC_BACKUP, 0, BL_SIZE))) {
		printk("ERR patch: needs a backup of the installed bootloader first\n");
		return;
	}
	if (patch_lines(0, SRC_NEW, "patch-change") == 0 && flash_crc(0, BL_SIZE) == NEW_BL_CRC32) {
		printk("OK patch\n");
	} else {
		printk("ERR patch\n");
	}
}

static void cmd_unpatch(void)
{
	if (!backup_valid()) {
		printk("ERR unpatch: no valid backup\n");
		return;
	}
	printk("%s unpatch\n", patch_lines(0, SRC_BACKUP, "unpatch-change") == 0 ? "OK" : "ERR");
}

static void cmd_roundtrip(void)
{
	if (!backup_valid() || !same(0, SRC_BACKUP, 0, BL_SIZE)) {
		printk("ERR roundtrip: needs the untouched bootloader and its backup\n");
		return;
	}
	nrf_power_gpregret_set(NRF_POWER, FLAG_REG, FLAG_TRY_OLD);
	printk("OK roundtrip: resetting\n");
	reset_now();
}

static int write_vectors(uint32_t sp, uint32_t reset, bool reset_first)
{
	uint8_t w0[4], w1[4];
	int err;

	sys_put_le32(sp, w0);
	sys_put_le32(reset, w1);
	if (reset_first) {
		err = flash_write(flash, 4, w1, 4);
		err = err ? err : flash_write(flash, 0, w0, 4);
	} else {
		err = flash_write(flash, 0, w0, 4);
		err = err ? err : flash_write(flash, 4, w1, 4);
	}
	if (err == 0 && (partition_word(0) != sp || partition_word(4) != reset)) {
		err = -EIO;
	}
	return err;
}

static void cmd_trampoline(void)
{
	if (trampoline_in_place()) {
		printk("OK trampoline: already in place\n");
		return;
	}
	if (!vectors_sane(own_sp(), own_reset(), APP_START, APP_END)) {
		printk("ERR trampoline: own vectors %08x %08x\n", own_sp(), own_reset());
		return;
	}
	if (!backup_valid() || !same(0, SRC_BACKUP, 0, BL_SIZE)) {
		printk("ERR trampoline: needs the untouched bootloader and its backup\n");
		return;
	}
	int err = write_vectors(own_sp(), own_reset(), true);

	printk("%s trampoline: reset vector %08x, %d\n", err ? "ERR" : "OK", partition_word(4), err);
}

static void cmd_body(void)
{
	if (!trampoline_in_place()) {
		printk("ERR body: the reset vector does not point to this program\n");
		return;
	}
	uint32_t t0 = k_uptime_get_32();
	int err = copy(0, SRC_NEW, 8, BL_SIZE);

	printk("%s body: %d, %u ms\n", err ? "ERR" : "OK", err, k_uptime_get_32() - t0);
}

static void cmd_trial(void)
{
	if (!trampoline_in_place() || !same(0, SRC_NEW, 8, BL_SIZE)) {
		printk("ERR trial: needs the trampoline and the new body\n");
		return;
	}
	nrf_power_gpregret_set(NRF_POWER, FLAG_REG, FLAG_TRY_NEW);
	printk("OK trial: resetting\n");
	reset_now();
}

static void cmd_commit(void)
{
	uint32_t sp = sys_get_le32(new_bootloader), reset = sys_get_le32(new_bootloader + 4);

	if (same(0, SRC_NEW, 0, BL_SIZE)) {
		printk("OK commit: already done, crc %08x\n", flash_crc(0, BL_SIZE));
		return;
	}
	if (!trampoline_in_place() || !same(0, SRC_NEW, 8, BL_SIZE)) {
		printk("ERR commit: needs the trampoline and the new body\n");
		return;
	}
	if (nrf_power_gpregret_get(NRF_POWER, FLAG_REG) != FLAG_PASSED) {
		printk("ERR commit: the new bootloader has not started this program yet (trial)\n");
		return;
	}
	if (!vectors_sane(sp, reset, 0, NEW_BL_LEN)) {
		printk("ERR commit: new vectors %08x %08x\n", sp, reset);
		return;
	}
	int err = write_vectors(sp, reset, false);

	if (err == 0 && (!same(0, SRC_NEW, 0, BL_SIZE) || flash_crc(0, BL_SIZE) != NEW_BL_CRC32)) {
		err = -EIO;
	}
	printk("%s commit: %d, crc %08x\n", err ? "ERR" : "OK", err, flash_crc(0, BL_SIZE));
}

static void cmd_restore(void)
{
	if (!backup_valid()) {
		printk("ERR restore: no valid backup\n");
		return;
	}
	if (same(0, SRC_BACKUP, 0, BL_SIZE)) {
		printk("OK restore: the partition already holds the backup\n");
		return;
	}
	int err = 0;

	if (!trampoline_in_place()) {
		err = vectors_sane(own_sp(), own_reset(), APP_START, APP_END) ?
		      write_vectors(own_sp(), own_reset(), true) : -EINVAL;
	}
	err = err ? err : copy(0, SRC_BACKUP, 8, BL_SIZE);
	if (err == 0) {
		uint8_t v[8];

		err = flash_read(flash, BACKUP_ADDR, v, sizeof(v));
		err = err ? err : write_vectors(sys_get_le32(v), sys_get_le32(v + 4), false);
	}
	if (err == 0 && !same(0, SRC_BACKUP, 0, BL_SIZE)) {
		err = -EIO;
	}
	printk("%s restore: %d, crc %08x\n", err ? "ERR" : "OK", err, flash_crc(0, BL_SIZE));
}

static void cmd_wipe(void)
{
	int err = flash_erase(flash, BACKUP_ADDR, BL_SIZE + 0x1000);

	printk("%s wipe: %d\n", err || backup_valid() ? "ERR" : "OK", err);
}

/* ---------------------------------------------------------------- measurement: how long the system timer takes to start
 *
 * The bootloader selects the 32.768 kHz crystal as the clock of the system timer (GRTC) and waits until
 * the timer reports ready. This repeats that start here, timed with an independent 1 MHz timer (TIMER20):
 * with the crystal running, with the crystal stopped for 4 s first, and with the internal low-power RC.
 * The kernel's own clock stands still meanwhile; interrupts are off.
 */
static void stopwatch_start(void)
{
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_STOP);
	nrf_timer_mode_set(NRF_TIMER20, NRF_TIMER_MODE_TIMER);
	nrf_timer_bit_width_set(NRF_TIMER20, NRF_TIMER_BIT_WIDTH_32);
	nrf_timer_prescaler_set(NRF_TIMER20,
				NRF_TIMER_PRESCALER_CALCULATE(NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER20), 1000000));
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_CLEAR);
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_START);
}

static uint32_t stopwatch_us(void)
{
	nrf_timer_task_trigger(NRF_TIMER20, NRF_TIMER_TASK_CAPTURE0);
	return nrf_timer_cc_get(NRF_TIMER20, NRF_TIMER_CC_CHANNEL0);
}

static void stopwatch_wait(uint32_t us)
{
	uint32_t t0 = stopwatch_us();

	while (stopwatch_us() - t0 < us) {
	}
}

/* As nrfy_grtc_sys_counter_start(busy_wait = true), with a time limit: microseconds until "ready" */
static uint32_t grtc_start_us(nrf_grtc_clksel_t clksel)
{
	nrf_grtc_clksel_set(NRF_GRTC, clksel);
	uint32_t t0 = stopwatch_us();

	nrf_grtc_sys_counter_set(NRF_GRTC, true);
#if NRFY_GRTC_HAS_SYSCOUNTER_ARRAY
	bool active = nrf_grtc_sys_counter_active_check(NRF_GRTC);

	if (!active) {
		nrf_grtc_sys_counter_active_set(NRF_GRTC, true);
	}
#else
	bool active = nrf_grtc_sys_counter_active_state_request_check(NRF_GRTC);

	if (!active) {
		nrf_grtc_sys_counter_active_state_request_set(NRF_GRTC, true);
	}
#endif
	while (!__nrfy_internal_grtc_sys_counter_ready_check(NRF_GRTC) && stopwatch_us() - t0 < 3000000U) {
	}
	uint32_t t = stopwatch_us() - t0;

	if (!active) {
#if NRFY_GRTC_HAS_SYSCOUNTER_ARRAY
		nrf_grtc_sys_counter_active_set(NRF_GRTC, false);
#else
		nrf_grtc_sys_counter_active_state_request_set(NRF_GRTC, false);
#endif
	}
	return t;
}

static void cmd_clocktest(void)
{
	nrf_clock_lfclk_t src = 0;
	bool lf = nrf_clock_is_running(NRF_CLOCK, NRF_CLOCK_DOMAIN_LFCLK, &src);
	uint32_t clkcfg = NRF_GRTC->CLKCFG;

	stopwatch_start();
	uint32_t s0 = stopwatch_us();
	uint64_t c0 = k_cycle_get_64();

	k_busy_wait(100000);
	printk("info clocktest: CLKCFG %08x, LFCLK running %d source %d; 100 ms busy wait = %u us on the stopwatch, "
	       "%u us on the system timer\n", clkcfg, lf, src, stopwatch_us() - s0, (uint32_t)(k_cycle_get_64() - c0));

	unsigned int key = irq_lock();

	/* 1. crystal running: stop the counter, start it again */
	nrf_grtc_sys_counter_set(NRF_GRTC, false);
	uint32_t warm = grtc_start_us(NRF_GRTC_CLKSEL_LFXO);

	/* 2. everything that asks for the crystal off for 4 s (it rings for a long time), then as at power-up */
	nrf_grtc_sys_counter_set(NRF_GRTC, false);
	nrf_grtc_clksel_set(NRF_GRTC, NRF_GRTC_CLKSEL_LFLPRC);
	nrf_clock_task_trigger(NRF_CLOCK, NRF_CLOCK_TASK_LFCLKSTOP);
	stopwatch_wait(4000000);
	bool lf_off = !nrf_clock_is_running(NRF_CLOCK, NRF_CLOCK_DOMAIN_LFCLK, &src);
	uint32_t cold = grtc_start_us(NRF_GRTC_CLKSEL_LFXO);

	/* 3. internal low-power RC as the timer's clock, crystal not requested by anything */
	nrf_grtc_sys_counter_set(NRF_GRTC, false);
	nrf_grtc_clksel_set(NRF_GRTC, NRF_GRTC_CLKSEL_LFLPRC);
	stopwatch_wait(4000000);
	uint32_t rc = grtc_start_us(NRF_GRTC_CLKSEL_LFLPRC);
	uint32_t clkcfg_rc = NRF_GRTC->CLKCFG;

	/* 4. back to what this program was built for: crystal, LFCLK started */
	nrf_grtc_sys_counter_set(NRF_GRTC, false);
	nrf_clock_task_trigger(NRF_CLOCK, NRF_CLOCK_TASK_LFCLKSTART);
	uint32_t back = grtc_start_us(NRF_GRTC_CLKSEL_LFXO);

	NRF_GRTC->CLKCFG = clkcfg;
	irq_unlock(key);
	printk("OK clocktest: timer start until ready: crystal running %u us; crystal cold %u us (LFCLK off before: %d); "
	       "internal RC %u us (CLKCFG %08x); crystal again %u us\n", warm, cold, lf_off, rc, clkcfg_rc, back);
}

/* The whole bootloader partition as text, for a look at what is installed */
static void cmd_dump(void)
{
	for (uint32_t off = 0; off < BL_SIZE; off += 32) {
		uint8_t b[32];

		if (flash_read(flash, off, b, sizeof(b))) {
			printk("ERR dump\n");
			return;
		}
		printk("D %04x ", off);
		for (size_t i = 0; i < sizeof(b); i++) {
			printk("%02x", b[i]);
		}
		printk("\n");
	}
	printk("OK dump\n");
}

static void run(const char *line)
{
	static const struct {
		const char *name;
		void (*fn)(void);
		bool writes;
	} cmds[] = {
		{ "probe", cmd_probe, true },           { "backup", cmd_backup, true },
		{ "rehearse", cmd_rehearse, true },     { "patch", cmd_patch, true },
		{ "unpatch", cmd_unpatch, true },
		{ "roundtrip", cmd_roundtrip, false },  { "trampoline", cmd_trampoline, true },
		{ "body", cmd_body, true },             { "trial", cmd_trial, false },
		{ "commit", cmd_commit, true },         { "restore", cmd_restore, true },
		{ "wipe", cmd_wipe, true },             { "dump", cmd_dump, false },
		{ "clocktest", cmd_clocktest, false },
	};

	if (strcmp(line, "s") == 0) {
		status("status", 0);
		return;
	}
	if (strcmp(line, "reboot") == 0) {
		printk("OK reboot: resetting\n");
		reset_now();
	}
	for (size_t i = 0; i < ARRAY_SIZE(cmds); i++) {
		if (strcmp(line, cmds[i].name) == 0) {
			if (cmds[i].writes && !usb_present()) {
				printk("ERR %s: needs USB power\n", line);
			} else {
				cmds[i].fn();
			}
			return;
		}
	}
	printk("ERR unknown command '%s'\n", line);
}

int main(void)
{
	uint32_t reas = nrf_reset_resetreas_get(NRF_RESET);
	uint32_t flag = nrf_power_gpregret_get(NRF_POWER, FLAG_REG);
	const char *via = "reset";
	char line[16];
	size_t len = 0;

	nrf_reset_resetreas_clear(NRF_RESET, reas);
	if (flag == FLAG_JUMPED_NEW || flag == FLAG_JUMPED_OLD) {
		/* no reset since the jump: the bootloader that was jumped into has started this program */
		if (reas == 0) {
			via = flag == FLAG_JUMPED_NEW ? "new-bootloader" : "old-bootloader";
			flag = flag == FLAG_JUMPED_NEW ? FLAG_PASSED : 0;
		} else {
			via = "reset-after-jump";
			flag = 0;
		}
		nrf_power_gpregret_set(NRF_POWER, FLAG_REG, flag);
	} else if (flag == FLAG_REFUSED) {
		via = "jump-refused";
		nrf_power_gpregret_set(NRF_POWER, FLAG_REG, 0);
	}

	gpio_pin_configure_dt(&usb_det, GPIO_INPUT);
	gpio_pin_configure_dt(&tpl_done, GPIO_OUTPUT_INACTIVE);
	if (device_is_ready(console)) {
		uart_irq_callback_set(console, uart_isr);
		uart_irq_rx_enable(console);
	}
	if (!device_is_ready(flash)) {
		printk("BLUPD v1 flash driver not ready\n");
	} else {
		status(via, reas);
	}

	for (;;) {
		int c = console_getc();

		if (c < 0) {
			if (!usb_present()) {
				/* on battery: nothing to do, power down (the wake timer tries again in a minute) */
				gpio_pin_set_dt(&tpl_done, 1);
				k_busy_wait(300000);
				gpio_pin_set_dt(&tpl_done, 0);
			}
			k_msleep(5);
		} else if (c == '\n' || c == '\r') {
			line[len] = '\0';
			if (len > 0) {
				run(line);
			}
			len = 0;
		} else if (len < sizeof(line) - 1) {
			line[len++] = (char)c;
		} else {
			len = 0;
		}
	}
	return 0;
}
