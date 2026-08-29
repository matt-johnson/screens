# Subjective rating scale

One scale, defined once, used forever. The value of a rating is entirely in its comparability
across months, so **do not improve this scale casually** — a changed scale silently breaks
comparison with every earlier result. If it must change, version it and keep the old definition.

**This is a draft. It needs sweetie's input before first use** — the words should be theirs,
because they are the only person who can calibrate them. See open question 31.

## What we record

Three numbers plus notes. All are needed; a single "how bad was it" number confounds baseline
with effect.

### 1. Baseline (0–10), recorded *before* exposure

Current migraine level with no screen involved. Typical days are 4–5; bad periods 7–8.
**If baseline is above the agreed threshold, abort — the test cannot produce information.**

### 2. Peak level during or after exposure (0–10)

The worst it got, and when.

### 3. Screen badness (0–10), the screen's own quality

Distinct from pain. How aversive the screen *itself* feels — the pull to look away, the visual
noise, the wrongness — independent of how bad the head already is. This is the measure that
survives a mediocre baseline day, and is probably the most useful of the three.

Suggested anchors, **to be replaced with sweetie's own words**:

| Score | Anchor |
| --- | --- |
| 0 | Like looking at paper in daylight. No sense of a screen being there |
| 2 | Fine. Could use this all day. *(Moto G 2025 should sit near here — calibrate against it)* |
| 4 | Noticeably a screen. Usable but there is a cost |
| 6 | Want to look away. Could push through for a task |
| 8 | Actively aversive. Pushing through will cost the rest of the day |
| 10 | Immediately intolerable. *(iPhone on iOS 26 should sit near here — calibrate against it)* |

**Calibrate against known devices.** The Moto G and the post-iOS-26 iPhone give us two fixed
points; anchoring the scale to real devices makes it far more stable than adjectives alone.

## Also record

- **Time to onset** of any change — the most under-recorded and probably most important variable.
- **Exposure duration.**
- **Any pre-pain warning sign** and when it appeared (eye strain, nausea, visual disturbance,
  aversion, neck tightening). Identifying a reliable early warning would let us abort tests
  before they cost a full migraine, and is worth actively hunting for.
- **Neck and upper back tightness** before and after — likely a modulator, currently untracked.
- **Glasses worn?** Should always be yes; record it anyway.
- **Free text.** The numbers will miss things. Sweetie's own description of *how* a screen is
  bad is often more diagnostic than the score — "shimmery" versus "harsh" versus "swimmy"
  point at different mechanisms.

## Recording

Into an observation file, using
[../02-observations/_template-observation.md](../02-observations/_template-observation.md).
