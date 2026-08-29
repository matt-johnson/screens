# Personal laptop (same model as work laptop, different panel)

- **Type:** laptop
- **Status:** **returned** (believed; confirmed with Matt 2026-08-29). No longer available.
- **Verdict:** bad
- **Verdict confidence:** high

## Identity

| Field | Value |
| --- | --- |
| Make / model | Same model as the work laptop |
| Panel model | **Unrecorded, and now unrecoverable** — the device was returned before its panel was identified |
| Everything else | **TODO** if any purchase records or photos survive |

## Verdict rationale

Bought specifically to replicate the work laptop. Shipped with a **different panel** and was
"clearly worse". This is the cleanest natural experiment in the project so far: same chassis,
same GPU, same OS, different panel → clearly different outcome.

## Control value: lost

A known-bad machine otherwise identical to a known-good one would have been the cleanest
experiment available — comparing panel EDIDs and flicker measurements could have named the
panel property that matters directly. **The device was returned, so this experiment is closed.**

**Lesson, and the reason this file is kept:** the machine was returned before anything was
measured off it. In future, **measure and dump the configuration of any device before returning
it** — a rolling-shutter video, an EDID dump, and a config dump take under an hour and cost
nothing, and they preserve most of the device's evidential value after the hardware is gone.
This is cheap insurance and should be standard practice for every returnable purchase.

## Open

- Was the badness ever attributed to something specific (PWM? dithering? resolution? coating?)
  or was it purely subjective?
- Do any purchase records, order confirmations, or photos survive that would identify the panel?

## Related

- [../../00-context/open-questions.md](../../00-context/open-questions.md) B2, C2
