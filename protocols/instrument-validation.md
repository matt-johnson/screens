# Validating an instrument against known-response devices

A test for deciding whether a measurement is worth trusting, before we build plans on it.
**Zero pain cost** — it uses devices whose subjective verdict we already know, so nobody has to
look at anything new.

## The problem it addresses

We have no instrument known to correlate with the trigger (see
[`../context/constraints.md`](../context/constraints.md#the-measurement-gap)). Without one, it
is easy to measure something, get a clean number, and conclude nothing of value — or worse,
clear a device that is actually bad.

## The test

We have two devices with strong, opposite, *known* subjective verdicts:

| Device | Verdict | Confidence |
| --- | --- | --- |
| [Moto G 2025](../inventory/devices/phone-moto-g-2025.md) | **good** — daily driver, clearly better than alternatives | High |
| [iPhone on iOS 26](../inventory/devices/phone-iphone-lcd.md) | **bad** — unusable, drove daily migraine from 4–5 to 7–8 | High |

Both are LCD phones, both are in our possession, and both can be measured freely.

**The test: point the candidate instrument at both. Can it tell them apart?**

## What the result means

The logic is one-directional, and worth being precise about:

- **If the instrument cannot separate them → it is not a sufficient discriminator.** Whatever
  it measures, it is not measuring the thing that makes a screen bad, or not measuring it
  sensitively enough. Do not use it to clear devices, and do not buy hardware on its say-so.
  This is a **disqualifying** result and it is definitive.

- **If the instrument does separate them → it has passed a necessary condition, and no more.**
  It might be tracking the real mechanism, or it might be tracking something that merely happens
  to differ between two unrelated phones. Two devices is a very small sample and they differ in
  countless ways. Promising, not proven.

So the test disqualifies cleanly but validates only weakly. That asymmetry is fine — the point
is to stop us relying on instruments that demonstrably cannot see the effect.

## Strengthening it

Every device with a confident subjective verdict is another anchor. As the inventory grows,
re-run the candidate instrument across all of them and check the ordering matches. A metric that
correctly ranks five known devices is worth considerably more than one that separates two.

Add anchors opportunistically: any device that gets a firm verdict should be measured while we
still have it (see the capture rule in [`../inventory/README.md`](../inventory/README.md)).

## First candidate to test: rolling-shutter video

**This should be run now — it costs nothing and we own everything needed.**

Film both phones per [`rolling-shutter-pwm-test.md`](rolling-shutter-pwm-test.md), identical
camera settings, identical brightness settings, in one session. Then ask: could someone tell
from the footage alone which phone is the good one?

The honest expectation is that **it may well fail**. Rolling-shutter video mostly sees backlight
modulation, and both devices are LCDs which may have similar backlight behaviour. If the
difference between them is temporal dithering or something in the rendering pipeline, the camera
will very likely miss it.

**A failure here is a genuinely useful result, not a wasted afternoon.** It would tell us that
our main cheap tool cannot see the mechanism that matters, which changes what we should buy and
what conclusions we are entitled to draw from clean footage. It also sets a concrete
specification for the *next* instrument: whatever we buy or build must pass this test.

## Second candidate: the Opple Light Master

Apply the same test before trusting it. If it separates the two phones, it is measuring
something relevant. If it does not — quite possible, since it integrates light over an area and
will average away per-pixel dithering — then it is a **PWM meter and nothing more.** Still worth
owning for that one axis, where it is genuinely good, but not a general screen-quality oracle,
and we should stop treating a clean Opple reading as a pass.

## Recording

Write the result as an observation tagged `instrument-validation`, and record the verdict in the
instrument's file in [`../inventory/devices/`](../inventory/devices/). An instrument that fails
this test keeps its file, with the failure recorded — that is what stops us quietly relying on
it again six months later.
