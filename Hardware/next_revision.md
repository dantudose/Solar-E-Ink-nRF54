# Changes for the next board revision

Things to change after revision I, the board that was built. Each one was found on that board.

## 1. Wake timer in one-shot mode, for a true ship mode

**Change:** connect U8 (TPL5111) pin 6, EN/ONE_SHOT, to GND instead of VBAT. Better: give it a 0 Ω resistor to GND and an unfitted one to VBAT, so either mode can be chosen at assembly.

**Why:** with EN/ONE_SHOT high (revision I), the TPL5111 powers the board every 60 s whatever the firmware does; the interval comes from R36 and cannot be switched off. The firmware's ship mode therefore still wakes for about 0.1 s every minute just to switch off again, which keeps the average current at an estimated 10 to 15 µA instead of the 3 µA measured between wakes. In one-shot mode the timer powers the board once per manual wake (its DELAY/M_DRV input: the buttons through D4-D6 and the RTC alarm through D14) and never by itself. Ship mode then becomes "RTC alarm off": nothing wakes the board until a button press or USB, and the shelf life is set by the cell's self-discharge.

**What changes in use:** nothing, as long as every wake re-arms the RTC alarm. On revision I every minute wake on battery already comes from the alarm (over 1,900 of them). What is lost is the timer's 60 s fallback: if a wake ever failed to re-arm the alarm, the clock would stop until a button is pressed. Worth considering with it: the RV-3032's periodic once-a-minute interrupt, which needs no re-arming, instead of the minute alarm.

**Check on the bench first:** the datasheet's text (TPL5111, SNAS659B, 7.4.1 and 7.4.3) says EN/ONE_SHOT must be hard-wired and is read at start-up, and that one-shot mode gives "just one pulse" per manual power-on, lasting the programmed interval. It does not say in words whether one-shot mode also gives a pulse at power-up (only in figures 9 and 10), nor that DRVn always falls after the interval without DONE. Try it on a revision I board first: lift pin 6 and wire it to GND.

**Firmware:** in one-shot mode the ship mode needs no per-minute check, and the 50 s limit of a battery session stays (the pulse still lasts at most the interval).

## 2. Already known

- **RTC backup capacitor:** put the CPH3225A back on VBACKUP (it went away with "Power RTC from VBAT" in revision H). Without it the time is lost whenever the battery is disconnected.
- **32.768 kHz crystal (Y2):** it runs about 50 ppm fast with the largest internal load capacitance; choose a crystal with a lower load capacitance, or add load capacitors.
- **Pin-1 marks** on the silkscreen of every IC footprint: JLCPCB's placement review turned nine parts the wrong way, mostly on footprints without a mark.
- **USB charging:** USB feeds the same harvester as the panel and charges at only 8 to 9 mA. A separate USB charger would be needed for fast charging.
- **Antenna matching:** Nordic's network is for a 1.6 mm board; this one is 1.0 mm. Tune it on a board, or ask Nordic (they offer it).
