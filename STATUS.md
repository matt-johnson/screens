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
| Cable and port choice matter | Low | Varied, no obvious difference noticed |
| Root cause is post-traumatic / cervicogenic, screens are an aggravator | High | Injury history, PT and Botox responsiveness |

The work-laptop belief is load-bearing for the whole "match the work laptop" strategy
and is the weakest link in the chain. See
[04-interventions/proposed/blind-verify-work-laptop.md](04-interventions/proposed/blind-verify-work-laptop.md).

## Currently active

Nothing yet. The repo was just set up.

## Immediate next steps

1. **Answer the open questions** in [00-context/open-questions.md](00-context/open-questions.md).
   Years of prior testing are currently only in Matt's head; getting them written down
   is the highest-value, zero-pain action available.
2. **Objective baseline, no human exposure required:** capture rolling-shutter video of
   every screen we own using the protocol in
   [05-protocols/rolling-shutter-pwm-test.md](05-protocols/rolling-shutter-pwm-test.md).
3. **Config diff, zero-pain:** dump display/GPU configuration from the work laptop and
   the new desktop and diff them —
   [04-interventions/proposed/config-diff-work-vs-desktop.md](04-interventions/proposed/config-diff-work-vs-desktop.md).
4. **Then, and only then**, spend subjective test budget on the highest-expected-value
   intervention.

## Open decisions

- Dual-boot Linux on the desktop? (research thread not yet written)
- Buy an Opple Light Master? (leaning yes — objective measurement routes around the
  pain cost of testing)
