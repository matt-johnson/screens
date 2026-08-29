# iPhone (LCD model, likely iPhone 11)

- **Type:** phone
- **Status:** **TODO** — still in our possession? *If so, keep it.*
- **Verdict:** bad (was: tolerable, before iOS 26)
- **Verdict confidence:** high

## Why this entry matters

**The single most informative event in the whole history.** Same hardware, same panel, same
backlight. A software update (iOS 26) took the device from broadly usable to totally unusable,
and sweetie's typical daily migraine level went from **4–5/10 to 7–8/10**.

Implications:

1. **Software rendering behaviour alone can be decisive.** The panel is not destiny. This
   justifies the entire strategy of chasing OS-level settings on the desktop.
2. It gives us a **controlled A/B that already happened**, if the device still exists and can
   be examined — or if a second device of the same model on an older iOS can be found.
3. Whatever iOS 26 changed is a strong candidate for the general mechanism. Candidates to
   research: changes to compositing and blur/transparency effects, colour management and tone
   mapping changes, dithering in gradient rendering, and any new animation or motion defaults.

This deserves a research thread of its own: `03-research/ios-26-rendering-changes.md`
(not yet written).

## Identity

| Field | Value |
| --- | --- |
| Model | **TODO** — believed iPhone 11, chosen for LCD |
| iOS version at failure | 26.x |
| iOS version when tolerable | **TODO** |

## Open

- Was "Reduce Motion" / "Reduce Transparency" ever tried after the update?
- Was downgrading iOS attempted or possible?

## Related

- [../../00-context/open-questions.md](../../00-context/open-questions.md) Q11
