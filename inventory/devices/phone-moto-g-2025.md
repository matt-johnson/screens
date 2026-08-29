# Moto G (2025)

- **Type:** phone
- **Status:** in use — sweetie's daily driver
- **Verdict:** good — **9 to 9.5** on the comfort scale (higher is better)
- **Verdict confidence:** high
- **Note:** "not obvious we have anything better." This is effectively our ceiling, so the
  realistic target for other devices is *matching* it, not beating it.

## Why this entry matters

**This is our clearest positive result.** A cheap, low-end LCD phone works noticeably better
than more expensive alternatives. Understanding *why* is high-value: whatever property makes
this device tolerable is a property we should be selecting for everywhere else.

Hypotheses worth testing (all zero-pain, since they are measurements of the device):

1. LCD rather than OLED — no per-pixel PWM, which is standard on OLED.
2. DC dimming rather than PWM backlight, or PWM at a benign frequency/depth.
3. Low-end panel with a **native 8-bit or 6-bit-without-FRC** pipeline — i.e. nothing clever
   enough to dither.
4. Lower resolution and simpler compositing — less processing between content and photons.
5. Modest peak brightness, so less need for aggressive dimming.

Hypothesis 3 is the most interesting: it inverts the usual assumption that better hardware is
better for us. **Cheaper and dumber may be the specification we actually want.**

## Identity

| Field | Value |
| --- | --- |
| Model | Moto G (2025) — exact variant **TODO** |
| Panel | LCD, model **TODO** |
| Android version | **TODO** |

## Measured flicker

**TODO** — this device should be measured early. It gives us a *known-good reference
waveform* to compare every other screen against.

## Related

- [../../protocols/rolling-shutter-pwm-test.md](../../protocols/rolling-shutter-pwm-test.md)
