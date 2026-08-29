# Known triggers and non-triggers

*Consolidated from initial-problem.txt (2026-08-29). Confidence reflects how well
established each item is, not how strong the effect is. Add to this file as observations
accumulate; link the observation that justifies each change.*

## Light sources

| Source | Verdict | Confidence | Notes |
| --- | --- | --- | --- |
| Natural daylight / direct sun | **Good** | High | Explicitly not a trigger, at any brightness |
| Incandescent bulbs | **Good** | High | Thermal emission, near-zero modulation |
| Most common LEDs | **Bad** | High | Flicker is the suspected mechanism |
| Some LEDs | Good | Medium | Which ones is unrecorded — see open questions |

**The key inference: brightness is explicitly not the problem.** The sun is the brightest
thing available and is fine. This rules out simple photophobia-by-luminance and points at
*temporal modulation* and *spatial noise*. Design every intervention accordingly — dimming
a screen is not a fix and may make PWM worse.

## Screen properties

| Property | Verdict | Confidence | Notes |
| --- | --- | --- | --- |
| PWM backlight dimming | **Bad** | High | Long-established across devices |
| Temporal dithering / FRC | **Bad** | Medium-high | Strongly suspected; not yet isolated on the new desktop |
| General image noise | **Bad** | Medium | Subjective; "start menu text is visibly pretty bad" on the new desktop |
| Cable type (HDMI/DP/etc.) | No obvious effect | Low | Varied deliberately, no difference noticed. Absence of evidence only |
| Port used | No obvious effect | Low | Same as above |
| **The source computer driving a fixed monitor** | **Matters** | Medium | Swap test with monitor, cable and desk fixed — [observation](../02-observations/2026-08-29-computer-swap-fixed-monitor.md). Unblinded, "not 100% trusted" |

The last row is the most constraining thing in this table. Because the monitor, cable, and
physical setup were all held constant, the difference has to lie in what the computer renders
or in how it negotiates the link — not in the panel, the cable, or the desk.

## Motion and content

This is a **separate axis from flicker** and deserves its own research thread.

| Content | Verdict | Confidence | Notes |
| --- | --- | --- | --- |
| Lightning, flashing, strobing | **Bad** | High | Reliable and strong. Applies to real lightning too, not just media |
| Emergency vehicle lights, construction strobes | **Bad** | High | |
| Car headlights strobing through highway barriers | **Bad** | High | Low-frequency spatial strobe from self-motion |
| Shaky cam | **Bad** | High | |
| Steady-camera TV and film | **Mostly fine** | High | A lot of media is genuinely OK |
| **Blue Prince camera motion** (forward movement *or* turning) | **Bad** | High | The clearest and most reproducible case we have |
| Blue Prince static-camera scenes with objects moving / changing colour | **Mostly fine** | Medium | Same engine, same panel, same session — only the camera differs |

The Blue Prince contrast is the most analytically tractable thing in this document: identical
hardware, identical renderer, identical session, and the only variable is whether the *whole
frame* is in motion. That points at global optical flow / full-frame temporal change rather
than local motion. Matt can capture arbitrary video segments and do frame-by-frame pixel
analysis — see `03-research/motion-analysis.md` (not yet written) for what would actually be
worth measuring before spending effort on it.

## Non-screen factors worth tracking

- Neck and upper back muscle state (see [person-profile.md](person-profile.md)) — likely
  modulates the threshold at which a screen becomes a trigger.
- Whether the prism glasses were worn.
- Prior VOC/air-quality work found air quality to be a significant separate factor. Confirm
  whether it interacts with screen tolerance.
