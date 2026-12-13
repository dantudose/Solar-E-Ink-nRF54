#include "ble.h"
#include "phone.h"

#include <errno.h>
#include <stdio.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/atomic.h>

enum { OFF, STARTING, UP, FAILED };
static atomic_t state;
static void (*volatile then)(void);
static K_SEM_DEFINE(done, 0, 1);

const char *ble_name(void)
{
	static char name[24];

	if (name[0] == '\0') {
		char suffix[5], code[5];

		phone_ids(suffix, code);
		snprintf(name, sizeof(name), "Solar E-Ink %s", suffix);
	}
	return name;
}

static void enabled(int err)
{
	if (err == 0) {
		bt_set_name(ble_name());
	}
	atomic_set(&state, err == 0 ? UP : FAILED);
	k_sem_give(&done);

	void (*ready)(void) = then;

	then = NULL;
	if (err == 0 && ready != NULL) {
		ready();
	}
}

static int start(void)
{
	if (atomic_cas(&state, OFF, STARTING)) {
		ble_name();             /* the device ID is read here, not in the Bluetooth thread */
		int err = bt_enable(enabled);

		if (err) {
			atomic_set(&state, FAILED);
			k_sem_give(&done);
			return err;
		}
	}
	return atomic_get(&state) == FAILED ? -EIO : 0;
}

/* bt_enable() does part of its work before it returns (about 20 ms, measured as a longer wake). For
 * the broadcast it runs in a thread of lower priority than the main one, so that it fills the time
 * the main thread spends waiting for the panel instead of adding to the wake.
 */
#define STARTER_PRIORITY 10
static K_THREAD_STACK_DEFINE(starter_stack, 2048);
static struct k_work_q starter;
static struct k_work start_work;

static void start_in_background(struct k_work *work)
{
	ARG_UNUSED(work);
	start();
}

void ble_enable_then(void (*ready)(void))
{
	static bool starter_up;

	if (atomic_get(&state) == UP) {
		ready();
		return;
	}
	then = ready;
	if (!starter_up) {
		k_work_queue_start(&starter, starter_stack, K_THREAD_STACK_SIZEOF(starter_stack), STARTER_PRIORITY, NULL);
		k_work_init(&start_work, start_in_background);
		starter_up = true;
	}
	k_work_submit_to_queue(&starter, &start_work);
}

int ble_enable(void)
{
	if (atomic_get(&state) == UP) {
		return 0;
	}
	int err = start();

	if (err) {
		return err;
	}
	if (k_sem_take(&done, K_SECONDS(3)) != 0) {
		return -ETIMEDOUT;
	}
	return atomic_get(&state) == UP ? 0 : -EIO;
}
