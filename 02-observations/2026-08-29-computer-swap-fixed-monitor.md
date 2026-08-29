---
date: unknown — occurred before 2026-08-29, exact date(s) not recorded
recorded: 2026-08-29
recall_confidence: medium
devices: [work-laptop, desktop-iris-xe, external-monitor]
intervention:
tags: [source-computer, hdmi, work-laptop-premise]
---

# Swapping only the source computer, into a fixed monitor, changes the outcome

*Retroactive entry, reconstructed from Matt's account on 2026-08-29. Filed under the date it
was recorded because the date(s) it happened are not known.*

## What happened

With the **external monitor, the HDMI cable, and the physical setup all held fixed**, the
source computer was swapped between the work laptop and other computers under test. The work
laptop seemed to cause less migraine trouble than the others.

Matt explicitly flags this as **not 100% trusted**.

## Conditions

| | |
| --- | --- |
| Monitor | Fixed — same external monitor throughout |
| Cable and port | Fixed — a single HDMI cable |
| Desk, chair, height, viewing distance | Fixed |
| Variable under test | **The source computer only** |
| Number of swaps / sessions | **Unknown** |
| Blinded | **Almost certainly not** |
| Baseline levels | Not recorded |
| Glasses worn | Presumed yes |

## Interpretation

If this holds, it is the most useful constraint we have, because of what it **rules out**:

- The **monitor** is not the sole cause. The same panel, at the same settings, produced
  different outcomes.
- The **cable and port** are not the cause, which is consistent with earlier attempts to vary
  them and notice nothing.
- **Desk, posture, monitor height, and viewing distance** are largely controlled. This
  substantially weakens — though does not eliminate — the cervicogenic-confound hypothesis for
  *this particular comparison*. Task type, session length, and time of day are still not
  controlled.

What is left is **everything the source computer does to the signal before it reaches the
cable**, in two layers:

1. **What is rendered** — OS compositor, text antialiasing, scaling, colour management, tone
   mapping, any GPU-side image "enhancement".
2. **How it is transmitted** — the pixel format and bit depth negotiated over HDMI (RGB vs
   YCbCr 4:4:4/4:2:2, full vs limited range, 8-bit vs 10-bit), and any dithering applied by the
   GPU to fit the chosen format.

Layer 2 is worth particular attention. A laptop and a small-form-factor desktop can negotiate
**different pixel formats over the same cable into the same monitor**, and a format that forces
colour conversion is exactly the kind of thing that introduces dithering. This is directly
readable from both machines with no exposure at all.

## Caveats on trust

The result is unblinded, of unknown repetition count, with no recorded baselines, and the
expectation effect points in the direction of the observed result. Treat it as a **strong lead,
not an established fact.** It raises the priority of the config diff; it does not remove the
need to verify the work-laptop premise properly.

## What this changes

- `STATUS.md`: added as a belief; narrows where the difference can live.
- `04-interventions/proposed/config-diff-work-vs-desktop.md`: promoted to clear top priority,
  and narrowed toward signal negotiation and rendering.
- `04-interventions/proposed/blind-verify-work-laptop.md`: Stage 2 (environment matching) is
  largely already satisfied; the remaining gap is blinding and repetition.
