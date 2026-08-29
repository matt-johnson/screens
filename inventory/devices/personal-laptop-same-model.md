# Personal laptop (same model as work laptop, different panel)

- **Type:** laptop
- **Status:** **returned** (believed; confirmed with Matt 2026-08-29). No longer available.
- **Verdict:** bad
- **Verdict confidence:** high

## Identity

| Field | Value |
| --- | --- |
| Make / model | Same model as the work laptop |
| Panel model | **Probably recorded — ask sweetie.** They knew to check the panel at the time and are believed to have written it down. Not yet retrieved into this repo |
| Everything else | **TODO** if any purchase records or photos survive |

## Verdict rationale

Bought specifically to replicate the work laptop. Shipped with a **different panel** and was
"clearly worse". This is the cleanest natural experiment in the project so far: same chassis,
same GPU, same OS, different panel → clearly different outcome.

## Control value: partly recoverable

The hardware is gone, so we cannot measure it. But **the panel model is probably still
recorded** — sweetie knew to check the panel at the time, which is how the difference was
spotted at all, and is believed to have written down which panel was the bad one.

That is worth retrieving, because a panel model is enough to look up published measurements.
Notebookcheck and similar publish PWM frequency and modulation depth per panel, and panel
datasheets state native bit depth and whether FRC is used. If the bad panel turns out to be
6-bit+FRC and the work laptop's is native 8-bit, that is a direct, specific finding obtained
from a device we no longer own — and a strong hypothesis for what to select on in future.

**Action:** get the panel model from sweetie's records and put it here, along with the work
laptop's for comparison. Zero cost, potentially high value. Tracked as question B2.

## Open

- **What was the panel model?** Ask sweetie — believed recorded.
- Was the badness ever attributed to something specific (PWM? dithering? resolution? coating?)
  or was it purely subjective?

## Related

- [../../context/open-questions.md](../../context/open-questions.md) B2, C2
