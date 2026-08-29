# iPhone (LCD model, likely iPhone 11)

- **Type:** phone
- **Status:** still in our possession, permanently on iOS 26 — **cannot be downgraded**
- **Verdict:** bad (was: tolerable, before iOS 26)
- **Verdict confidence:** high

## Why this entry matters

**The single most informative event in the whole history.** Same hardware, same panel, same
backlight. A software update (iOS 26) took the device from broadly usable to totally unusable,
and sweetie's typical daily migraine level went from **4–5/10 to 7–8/10**.

Implications:

1. **Software rendering behaviour alone can be decisive.** The panel is not destiny. This
   justifies the entire strategy of chasing OS-level settings on the desktop.
2. Whatever iOS 26 changed is a strong candidate for the general mechanism. Candidates to
   research: changes to compositing and blur/transparency effects, colour management and tone
   mapping changes, dithering in gradient rendering, and any new animation or motion defaults.

This deserves a research thread of its own: `03-research/ios-26-rendering-changes.md`
(not yet written).

## Identity

| Field | Value |
| --- | --- |
| Model | **TODO** — believed iPhone 11, chosen for LCD |
| iOS version at failure | 26.x |
| iOS version when tolerable | **TODO** — the version it was on immediately before updating |

## The A/B we cannot run

Apple only signs recent iOS versions, so **downgrading is not possible**. The regression is a
**one-way observation, not a reversible experiment**: we have the "after" state and no way back
to "before".

What that leaves us:

- **Still usable as a known-bad reference.** When we get a flicker meter, measuring this device
  gives us a numeric anchor at the intolerable end of the scale, which is genuinely useful for
  calibrating the [rating scale](../../05-protocols/subjective-rating-scale.md) and for
  screening future purchases. It costs no exposure to measure a phone.
- **Still worth researching.** Understanding what iOS 26 changed in the rendering pipeline may
  generalise to what we should be looking for on the desktop, even though we can't test it here.
- **Settings on the current version are still testable** — see Open below.

## Open

- Was "Reduce Motion" / "Reduce Transparency" ever tried after the update? These are the
  closest thing to a partial revert available, they are free, and they can be toggled back
  instantly. Worth trying before writing the device off.
- What iOS version was it on immediately before the update?

## Related

- [../../00-context/open-questions.md](../../00-context/open-questions.md) B6, C7
