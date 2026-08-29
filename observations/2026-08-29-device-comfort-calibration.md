---
date: 2026-08-29
recorded: 2026-08-29
recall_confidence: high
devices: [phone-moto-g-2025, phone-iphone-lcd, instrument-pixel-8, matt-laptop-oled]
intervention:
tags: [rating-scale, calibration, anchors]
---

# First calibration of the comfort scale against real devices

## What happened

Matt gave rough comfort ratings for four devices on a **0–10 scale where higher is better**
("safety range"), from memory of sweetie's experience.

| Device | Rating | Notes |
| --- | --- | --- |
| [Moto G 2025](../inventory/devices/phone-moto-g-2025.md) | **9 – 9.5** | "not obvious we have anything better" — effectively our ceiling |
| [iPhone](../inventory/devices/phone-iphone-lcd.md), before iOS 26 | **8 – 9** | |
| [iPhone](../inventory/devices/phone-iphone-lcd.md), after iOS 26 | **4 – 5** | Same hardware |
| [Pixel 8](../inventory/devices/instrument-pixel-8.md) (Matt's phone, obvious PWM) | **below 3** | |
| [Matt's laptop](../inventory/devices/matt-laptop-oled.md) (OLED) | **unknown, somewhere in [3, 10]** | Never used for extended periods |

## Interpretation

This is the first time the scale has been anchored to real devices, and it does more work than
its roughness suggests.

**The iOS 26 regression is a ~4-point drop on a 10-point scale, from a software update on
unchanged hardware.** That is a very large effect, and it sits in the middle of the scale rather
than at an extreme — so a device can be substantially bad without being a Pixel-8-grade
disaster. Any test we design has to be able to resolve differences of this size in the middle of
the range, not just tell the ceiling from the floor.

**The Moto G at 9–9.5 is close to the ceiling and we have nothing better.** Worth sitting with:
the best device we have found is a cheap LCD phone. That is consistent with the "cheaper and
dumber is better" theory, and it means the realistic target for the desktop is *matching* the
Moto G, not beating it.

**Matt's laptop is not evidence of anything yet.** The earlier entry overstated it. All that is
actually known is that it is **not an active disaster** during brief use — which places it
somewhere in [3, 10] and no more. Brief exposure cannot distinguish a 4 from a 9, and the
latency question (D1) is exactly why: if onset takes an hour, ten minutes of use tells us
nothing. Corrected in the device file.

**The Pixel 8 gives us a floor anchor with a known mechanism.** It is below 3 and has obvious
PWM. That makes it useful as a positive control for any instrument: a method that cannot flag
the Pixel 8 is not working.

## What this changes

- [`../protocols/subjective-rating-scale.md`](../protocols/subjective-rating-scale.md) rewritten
  to use this 0–10 higher-is-better scale, anchored on these devices, replacing the draft scale
  which ran the other way round.
- [`../inventory/devices/matt-laptop-oled.md`](../inventory/devices/matt-laptop-oled.md)
  corrected — the "OLED that doesn't bother them" claim was overstated.
- Device files updated with ratings.

## Caveats

Ratings are Matt's recollection of sweetie's experience, not sweetie's own numbers. **Worth
confirming with sweetie directly**, both because they are the only one who can calibrate the
scale and because a difference between Matt's estimate and sweetie's own rating would itself be
informative — see question A8.
