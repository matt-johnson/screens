# Matt's personal laptop (OLED)

- **Type:** laptop
- **Status:** in use — Matt's machine; **not a device sweetie has used much**
- **Verdict:** unknown — somewhere in **[3, 10]** on the comfort scale, and no better resolved
- **Verdict confidence:** n/a — never used by sweetie for any extended period
- **Owner:** Matt

## Why it has an entry

Two reasons, one minor and one potentially significant.

**Minor:** it is where this repo is being worked on, and it has a working Windows + WSL
environment, so it is the natural place to develop and validate anything in `scripts/windows/`
before it is taken near the machines under investigation. The dump script was verified here on
2026-08-29.

**Possibly interesting:** it is an OLED, and OLED normally means low-frequency per-pixel PWM —
usually a worst case. All we actually know is that it was **not an active disaster** during
brief use. That is a much weaker claim than "it's fine", and is treated as such below.

## Identity

| Field | Value |
| --- | --- |
| Computer name | `XPSWMOBO` |
| Internal panel | `SDC414D` — Samsung Display, product code 414D, manufactured 2020 |
| External monitors seen | `GGL E27D` (Google/"P2718EC"), `SAM 74A6` (Samsung) |
| GPU / OS / driver | See the dump at `data/measurements/2026-08-29-matt-laptop-display-config.txt` |

## The interesting bit

The panel is OLED, and OLED normally means **per-pixel PWM at low frequency** — usually one of
the worst cases for photosensitivity. Yet the report is that this machine is **not particularly
bad** for sweetie, on the understanding that its PWM frequency is very high.

If that holds up, it is a useful datapoint in two directions:

1. **It supports frequency mattering, not just presence of PWM.** Most of our thinking treats
   PWM as binary. A high-frequency-PWM OLED being tolerable while common LEDs are not suggests
   the axis is frequency (and modulation depth), which is measurable and therefore actionable.
2. **It would be a partial counterexample to "cheaper and dumber is better"**, which is the
   working theory for why the Moto G succeeds. Worth knowing which theory survives.

**Both claims are currently unverified.** "IIUC the PWM is at a very high frequency" is a
recollection, not a measurement, and "does not seem to be particularly bad" is not the same as
"tested". Do not build on either until measured.

## Actions

- **Measure it.** Rolling-shutter video, and a flicker meter when we have one. Zero exposure
  required — it is a measurement of a device, not a test on a person. This also makes it a third
  anchor for [instrument validation](../../protocols/instrument-validation.md) *if* a subjective
  verdict is ever established.
- **Find the actual panel spec.** `SDC414D` is enough to search for published PWM measurements.
- **Do not assume it is fine.** "Seems okay briefly" carries very little weight, for the reason
  above. If it were to test well under sustained use that would be a valuable result — but it
  needs a real test, and that costs exposure, so it should queue behind the zero-pain work.

## Related

- [../../protocols/instrument-validation.md](../../protocols/instrument-validation.md)
- [../../scripts/windows/dump-display-config.ps1](../../scripts/windows/dump-display-config.ps1) — verified on this machine
