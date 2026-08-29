---
date: 2025-10 (approximate — "last fall", recalled 2026-08-29)
recorded: 2026-08-29
recall_confidence: high
devices: [phone-iphone-lcd]
intervention:
tags: [ios-26, settings, negative-result]
---

# iPhone "Reduce Motion" was tried and was not enough

## What happened

After the iOS 26 update made the iPhone unusable, the **Reduce Motion** accessibility setting
was enabled, in autumn 2025. It **did not resolve the problem.** The phone remained unusable
and was replaced by the Moto G 2025.

## Conditions

Not formally tested — this was a practical attempt to rescue a daily-use device, not a
controlled trial. No baseline or rating was recorded.

## Interpretation

A clear negative result, and useful in two directions:

1. **It closes the cheapest available lever on that device.** Do not re-suggest Reduce Motion
   for this phone.
2. **It weakly separates two mechanisms.** Reduce Motion targets UI *animation* — parallax,
   zoom transitions, motion effects. If animation were the whole story, this should have helped
   materially. That it did not points at something more pervasive in how iOS 26 renders: the
   compositing pipeline, colour management, or dithering, rather than motion effects per se.

   Held loosely. Reduce Motion does not disable all animation, and an unusable device may have
   been past the point where a partial fix could show through.

## On "maybe it's better now"

Whether iOS updates since ~January 2026 improved matters is **unknown, and there is currently
no specific reason to think so** — no release note, bug report, or community finding has been
identified pointing that way. Re-testing on the current iOS should be treated as a fresh
speculative test that costs exposure, not as a likely fix. If a concrete reason appears (a
documented rendering change, a report from the photosensitivity communities), record it in
`research/ios-26-rendering-changes.md` and *then* reconsider.

## What this changes

- `inventory/devices/phone-iphone-lcd.md`: Reduce Motion moved from "worth trying" to "tried,
  insufficient".
- `context/open-questions.md`: question C7 answered and removed.
