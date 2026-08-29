# Validating instruments against known-response devices

How to work out what a measurement is actually good for, before we build plans on it.
**Zero pain cost** — it uses devices whose verdict we already know.

## The problem

We have no instrument known to correlate with the trigger (see
[`../context/constraints.md`](../context/constraints.md#the-measurement-gap)). It is easy to
measure something, get a clean number, and conclude nothing of value — or worse, clear a device
that is actually bad.

## The model that shapes everything here

**Assume there are several independent variables, each sufficient on its own to trigger a
migraine, at any level of the others.** PWM might be one; temporal dithering another; motion
another; something we have not named yet another.

This model is not proven, but it fits what we see — the iPhone regressed on software alone while
its panel stayed constant, and the Blue Prince camera result is clearly not about flicker — and
it has sharp consequences that are easy to get wrong:

1. **An instrument can condemn a device, but can never clear one.** If a flicker meter finds bad
   PWM, the device is bad — done, no exposure needed, high confidence. If it finds nothing, we
   have ruled out *one* variable and learned nothing about the others. Clean readings are weak;
   dirty readings are strong. Never invert this.

2. **A test covering 4 of 5 causes is extremely valuable and still not sufficient.** It would
   reject a large fraction of bad devices for free, which is exactly what we want given our
   testing costs. It would still never certify a device as good. Both halves matter: do not
   dismiss a partial test as useless, and do not treat it as a pass.

3. **The goal is a battery, not a metric.** Stop looking for *the* measurement that predicts
   sweetie's response. Accumulate cheap screens, each covering one variable, and require a
   candidate device to pass all of them — while remembering that passing all of them is still
   not a guarantee, because we do not know how many variables there are.

4. **The qualitative description may be the most diagnostic thing we have.** If several distinct
   mechanisms exist, "shimmery" versus "harsh" versus "swimmy" may indicate *which one* is
   firing. Record sweetie's own words carefully — they may separate causes that no instrument we
   own can.

## The anchor devices

Devices with known, confident verdicts, from the
[calibration observation](../observations/2026-08-29-device-comfort-calibration.md). Comfort
scale, higher is better:

| Device | Rating | Known mechanism |
| --- | --- | --- |
| [Moto G 2025](../inventory/devices/phone-moto-g-2025.md) | 9 – 9.5 | — (our ceiling) |
| [iPhone](../inventory/devices/phone-iphone-lcd.md) before iOS 26 | 8 – 9 | — |
| [iPhone](../inventory/devices/phone-iphone-lcd.md) after iOS 26 | 4 – 5 | **Software only.** Whatever changed, it is not the panel |
| [Pixel 8](../inventory/devices/instrument-pixel-8.md) | below 3 | **Obvious PWM** |

Two of these pairs are especially useful, because each isolates a different thing:

- **Pixel 8 vs. Moto G** — differ on PWM, a *known* mechanism. This is a **positive control**:
  any flicker-detection method that cannot separate these two is simply **broken**, or being
  used wrong.
- **iPhone before vs. after iOS 26** — differ on *software alone*. Whatever separates these is
  not a panel property. An instrument that can separate this pair is detecting something in the
  rendering pipeline, which is the mechanism we have least ability to see.

## The test, and how to read it

Point the candidate instrument at the anchors. Then interpret carefully:

| Result | Conclusion |
| --- | --- |
| Fails the **Pixel 8 vs. Moto G** control | The instrument or the method is **broken**. Fix it before drawing any conclusion |
| Passes the control, fails **iPhone before/after** | The instrument works, but **does not cover the rendering-side mechanism**. Still useful for the PWM axis. Note the limit and keep using it *for that axis only* |
| Separates both pairs | Covers more than one axis. Promising — and still not a licence to clear devices |

**This is the correction to an earlier version of this file**, which claimed that failing to
separate the Moto G from the post-iOS-26 iPhone "definitively disqualifies" an instrument. That
is wrong under the multi-cause model: an instrument measuring variable X will naturally fail on
a pair that differs on variable Y, while remaining genuinely valuable for X. **Failure localises
an instrument's coverage; it does not condemn the instrument.**

## First candidate: rolling-shutter video

Run this now — it costs nothing and we own every device involved. Film all anchors per
[`rolling-shutter-pwm-test.md`](rolling-shutter-pwm-test.md), identical camera settings, one
session.

Expected: it should **pass** the Pixel 8 control easily, since that phone has obvious PWM. It
will quite possibly **fail** the iPhone before/after comparison — we only have the "after" state
to film, and the method mostly sees backlight modulation rather than rendering.

Either way we learn where the tool's coverage ends, which tells us what the *next* instrument
has to do.

## Second candidate: the Opple Light Master

Same treatment before trusting it. Expect it to pass the PWM control convincingly and to miss
rendering-side effects, since it integrates light over an area and will average away per-pixel
dithering. If so it is **an excellent PWM meter and nothing more** — worth owning for that one
axis, where it beats everything else we have, but not a general screen-quality oracle.

## Recording

Write the result as an observation tagged `instrument-validation`, and record the **coverage** —
which axes it can and cannot see — in the instrument's file in
[`../inventory/devices/`](../inventory/devices/). Coverage limits are the point: an instrument
whose blind spots are written down stays useful, while one assumed to see everything quietly
misleads us.
