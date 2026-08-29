# Pixel 8 — rolling-shutter flicker camera

- **Type:** instrument (also a phone, but listed here for its measurement role)
- **Status:** in use
- **Owner:** Matt

## What it can measure

Slow-motion video (up to 240 fps) plus CMOS rolling shutter. Filming a screen or lamp reveals
temporal modulation as **dark banding rolling through the frame**. Good for:

- Yes/no detection of PWM backlight flicker.
- Rough comparison between two light sources filmed under identical settings.
- Detecting gross temporal dithering as pixel-level shimmer on flat colour fields (harder;
  requires macro framing and a static camera).

## What it cannot measure

- **Absolute flicker frequency**, reliably. Banding depends on shutter speed, frame rate, and
  the interaction between the two; it aliases badly.
- **Modulation depth**, which matters as much as frequency.
- Anything about the screen's *content* rendering as opposed to its *backlight*.

Treat it as a **detector, not a meter**. Its output is "there is flicker here" and "this looks
worse than that under identical settings" — never a number to quote.

## Important caveat

The Pixel 8's own OLED screen is itself a likely trigger and must not be used for reviewing
footage in front of sweetie. Review footage on a known-tolerable screen or transfer it to a
computer.

## Validation status: UNTESTED

We have not established that this method can see the thing that matters. The test is whether it
can distinguish the Moto G from the post-iOS-26 iPhone — see
[../../protocols/instrument-validation.md](../../protocols/instrument-validation.md). **Run this
before relying on any rolling-shutter result.** It costs nothing and we own both devices.

There is a real chance it fails: both are LCDs with possibly similar backlight behaviour, and
the camera mostly sees backlight modulation rather than rendering. A failure would be an
important finding about our tooling, not a wasted afternoon.

## Protocol

[../../protocols/rolling-shutter-pwm-test.md](../../protocols/rolling-shutter-pwm-test.md)
