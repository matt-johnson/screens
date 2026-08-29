# Subjective rating scale

One scale, defined once, used forever. The value of a rating is entirely in its comparability
across months, so **do not change this scale casually** — a changed scale silently breaks
comparison with every earlier result. If it must change, version it and keep the old definition.

## The comfort scale: 0–10, higher is better

This is the scale Matt and sweetie already use naturally, so it is the one we keep. Note it runs
**opposite to a pain scale** — 10 is a good screen, 0 is an unusable one. Always label which
scale a number is on.

### Anchors

Anchored on real devices rather than adjectives, because devices are stable reference points and
adjectives drift. From the
[calibration observation](../observations/2026-08-29-device-comfort-calibration.md), 2026-08-29:

| Rating | Anchor |
| --- | --- |
| **10** | Paper in daylight. No sense of a screen being there |
| **9 – 9.5** | **Moto G 2025.** Our best device; nothing better found so far |
| **8 – 9** | **iPhone before iOS 26.** Fine for daily use |
| **6 – 7** | Usable but with a cost; want to look away eventually |
| **4 – 5** | **iPhone after iOS 26.** Actively bad. Pushing through costs the rest of the day |
| **below 3** | **Pixel 8** (obvious PWM). Immediately intolerable |

**Use the device names, not the numbers, when rating.** "About like the old iPhone" is far more
reliable than "a 7", and it converts to a number afterwards. Sweetie has direct experience of
every anchor.

### Two things this calibration tells us

- The iOS 26 regression was a **~4-point drop from a software change on unchanged hardware.**
  Effects of that size are what we are hunting, and they live in the *middle* of the scale.
- **A rating in the middle is the dangerous case.** A device at 5 is not obviously broken during
  a short trial, but is not usable either. Short exposures cannot distinguish a 4 from a 9 —
  which is why "seemed okay when I tried it briefly" is not evidence.

## What to record

Three numbers plus notes. A single "how bad was it" number confounds the screen with the day.

1. **Baseline migraine level before exposure (0–10, higher = worse pain).** Typical days 4–5,
   bad periods 7–8. Above the agreed threshold, abort — the test cannot produce information.
2. **Peak migraine level during or after (0–10, higher = worse pain),** and when it peaked.
3. **Screen comfort (0–10, higher = better)** on the scale above. This is the screen's own
   quality, distinct from how bad the head already was, and it is the measure that survives a
   mediocre baseline day.

## Also record

- **Time to onset** of any change. The most under-recorded and probably most important variable
  (question D1). Without it we cannot tell whether a short test is even valid.
- **Exposure duration.** Note explicitly if it was brief — brief exposures cannot resolve the
  middle of the scale.
- **Any pre-pain warning sign** and when it appeared: eye strain, nausea, visual disturbance,
  aversion, neck tightening. A reliable early warning would let us abort tests before they cost
  a full migraine, and is worth actively hunting for.
- **Neck and upper back tightness** before and after — likely a modulator, currently untracked.
- **Glasses worn?** Should always be yes; record it anyway.
- **Free text.** The numbers will miss things. Sweetie's own description of *how* a screen is
  bad is often more diagnostic than the score — "shimmery" vs "harsh" vs "swimmy" point at
  different mechanisms, and with several independent causes likely in play (see
  [instrument-validation.md](instrument-validation.md)), the qualitative description may be what
  tells us *which* cause is active.

## Recording

Into an observation file, using
[../observations/_template-observation.md](../observations/_template-observation.md).
