# Status

**Last updated:** 2026-08-29
*Update this file whenever an intervention changes status or a major observation lands.
It should always answer: what do we believe, what are we doing, what's next.*

## The one-line problem

A new personal desktop (Intel Iris Xe) driving a deliberately-chosen low-flicker
external monitor still triggers migraines, despite being specced and driver-matched
to a work laptop that appears to be tolerable.

## What we currently believe

| Belief | Confidence | Basis |
| --- | --- | --- |
| PWM backlight flicker is a trigger | High | Long-standing, consistent across devices |
| Temporal dithering / FRC is a trigger | Medium-high | Inferred; not yet isolated on the new desktop |
| Image noise in general is a trigger | Medium | Subjective; "start menu text looks bad" |
| On-screen motion is an independent trigger from flicker | Medium-high | Blue Prince camera motion vs. static-camera animation |
| The work laptop is genuinely tolerable | **Low-medium** | Possibly wishful thinking; never blind-tested |
| We have no *validated* instrument | High | PWM is measurable; dithering and "image noise" are not, and no method has yet been shown to separate a known-good device from a known-bad one. See [constraints](context/constraints.md#the-measurement-gap) |
| **The difference lives in the source computer, not the monitor, cable, or desk** | **Medium** | Swap test with everything else fixed — [observation](observations/2026-08-29-computer-swap-fixed-monitor.md); explicitly "not 100% trusted" |
| Cable and port choice matter | Low | Varied, no obvious difference noticed |
| Root cause is post-traumatic / cervicogenic, screens are an aggravator | High | Injury history, PT and Botox responsiveness |

**The two beliefs in bold are the ones everything else rests on.**

The work-laptop belief is load-bearing for the whole "match the work laptop" strategy and is
the weakest link in the chain. See
[interventions/proposed/blind-verify-work-laptop.md](interventions/proposed/blind-verify-work-laptop.md).

The swap result is the most useful constraint we have, because of what it rules out. With the
monitor, HDMI cable, desk, chair, and viewing distance all held constant and only the source
computer changed, the remaining difference must lie in **what the computer renders** (compositor,
antialiasing, scaling, colour management) or **how it transmits it** (pixel format, bit depth,
and range negotiated over HDMI, plus any GPU-side dithering to fit that format). Both are
readable from each machine with **zero exposure**, which makes the config diff the obvious next
move. It is unblinded and of unknown repetition count, so it is a strong lead, not a fact.

## Currently active

Nothing yet, but the **first concrete test is ready to run**: read the link parameters off both
machines per [protocols/reading-link-parameters.md](protocols/reading-link-parameters.md), then
apply [interventions/proposed/match-link-parameters.md](interventions/proposed/match-link-parameters.md).

This is a good first demonstration of the whole method because it iterates at **zero pain cost**
— "the Start menu text looks bad" is visible to Matt, so the loop of change-a-setting,
re-photograph-the-text, compare needs no exposure at all.

## Immediate next steps

1. **Answer the open questions** in [context/open-questions.md](context/open-questions.md).
   Years of prior testing are currently only in Matt's head; getting them written down
   is the highest-value, zero-pain action available.
2. **Objective baseline, no human exposure required:** capture rolling-shutter video of
   every screen we own using the protocol in
   [protocols/rolling-shutter-pwm-test.md](protocols/rolling-shutter-pwm-test.md).
3. **Read the link parameters off both machines — the clear top technical priority.** Colour
   format, quantisation range, bit depth, HDR/ACM. Zero pain, an afternoon, GUI only.
   **Print [protocols/worksheets/display-settings-worksheet.md](protocols/worksheets/display-settings-worksheet.md)
   and fill one in per machine**, then act on
   [interventions/proposed/match-link-parameters.md](interventions/proposed/match-link-parameters.md).
4. **Validate the rolling-shutter method** by pointing it at the Moto G and the post-iOS-26
   iPhone — [protocols/instrument-validation.md](protocols/instrument-validation.md). Zero pain,
   we own both devices, and it tells us whether our main cheap instrument can see the effect at
   all. Can be done in parallel with the above.
5. **Get the panel model of the returned laptop** from sweetie's records (question B2). A panel
   model is enough to look up published PWM figures and native bit depth — potentially a
   specific finding from a device we no longer own.
6. **Then, and only then**, spend subjective test budget on the highest-expected-value
   intervention.

## Known dead ends

Recorded so they are not re-proposed:

- **iPhone "Reduce Motion"** — tried autumn 2025, not enough
  ([observation](observations/2025-10-00-iphone-reduce-motion-insufficient.md)). No specific
  evidence that later iOS releases improved matters.
- **Cable and port swaps** on the desktop — varied without noticed effect.

## Open decisions

- Dual-boot Linux on the desktop? (research thread not yet written)
- Buy an Opple Light Master? (leaning yes — objective measurement routes around the
  pain cost of testing)

## Controls we no longer have

- **The rejected same-model laptop was returned.** We cannot compare its panel against the work
  laptop's, so the "same chassis, different panel" experiment is closed.
- **The iPhone cannot be downgraded below iOS 26.** The software-only regression is a one-way
  observation, not a reversible A/B.
