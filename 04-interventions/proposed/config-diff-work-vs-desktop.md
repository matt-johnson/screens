---
id: config-diff-work-vs-desktop
status: proposed
created: 2026-08-29
updated: 2026-08-29
devices: [work-laptop, desktop-iris-xe, external-monitor]
pain_cost: none
reversible: yes
---

# Dump and diff all display configuration: work laptop vs. new desktop

## Hypothesis

The desktop was matched to the work laptop on GPU, driver version, and Windows edition, yet
behaves differently. Therefore the difference lies in configuration that "same driver version"
does not cover. A complete, mechanical diff of both machines' display state will surface it
without any subjective testing.

## Rationale

This is the highest-value zero-pain action available on the hardware we already own. It costs
nothing but time, requires no exposure, and every candidate it surfaces becomes a cheap,
targeted intervention instead of a guess.

Specific things the diff should catch:

- **HDR / Auto Colour Management (ACM)** state — changes the whole composition pipeline.
- **Colour profile / ICC** assigned to each display, and whether it is being actively applied.
- **Bit depth and colour format negotiated over the link** (RGB vs YCbCr 4:4:4/4:2:2, 8 vs 10 vs
  12 bit). A laptop's internal eDP panel and an external DisplayPort/HDMI link negotiate this
  very differently — a strong candidate for why matched hardware behaves differently.
- **Refresh rate and VRR/adaptive sync** state.
- **ClearType / subpixel antialiasing** and font smoothing settings — the "Start menu text is
  visibly bad" observation points here directly.
- **Display scaling** and whether any non-integer scaling is in use.
- **Intel Graphics Command Center** settings: contrast enhancement, sharpness, colour
  enhancement, film mode, power-saving display features. Intel's **Display Power Saving /
  "Panel Self Refresh"** features actively modulate backlight and content and are a prime suspect.
- **Panel identity via EDID** for the external monitor as seen from each machine — confirm both
  machines read the same capabilities from it.

## Cost

| | |
| --- | --- |
| Money | $0 |
| Time | 1–2 hours |
| **Pain** | **None** — no subjective exposure required |
| Risk | Read-only. The dump script must not change anything. |

## Procedure

1. Run `06-scripts/windows/dump-display-config.ps1` on the **work laptop**. If IT policy blocks
   any query, note which and continue — a partial dump is still useful.
2. Run the same script on the **desktop**.
3. Run it on the desktop a second time with the monitor on a different port/cable, to capture
   whether link negotiation differs.
4. Commit both outputs to `07-data/measurements/` with dated filenames.
5. Diff them. Record every difference, however irrelevant it looks.
6. For each difference, open a proposed intervention or note why it can be dismissed.

*Note: this repo has no dump script yet — writing it is the first task of this intervention.*

## How to undo it

Nothing to undo; the script is read-only by design. Verify that before running it on the work
laptop.

## Success criteria

**Success:** a committed, side-by-side diff of both machines, and at least one concrete
candidate difference promoted to its own intervention.

**Failure:** the two machines are configured identically in every readable respect. That would
be a genuinely important negative result — it would push suspicion onto non-graphics factors
(desk setup, posture, session length, viewing distance) or onto the premise that the work
laptop is fine at all.

## Results

*Not yet run.*
