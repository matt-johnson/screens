---
id: blind-verify-work-laptop
status: proposed
created: 2026-08-29
updated: 2026-08-29
devices: [work-laptop, desktop-iris-xe, external-monitor]
pain_cost: medium
reversible: yes
---

# Verify that the work laptop is actually tolerable

## Hypothesis

The work laptop is tolerable in a way the desktop is not, and this difference is real rather
than an artefact of expectation, context, or necessity.

**We are trying to falsify this**, not confirm it.

## Rationale

The entire "replicate the work laptop" strategy depends on this. The brief flags it explicitly:
*"we both have some concerns that this is sort of a wishful thinking because it would be quite
inconvenient to accept that the work laptop was making things worse."*

That is a textbook motivated-reasoning risk, and the belief has never been blinded.

**Partially addressed already.** A swap test has been done with the monitor, HDMI cable, desk,
chair, and viewing distance all held fixed, changing only the source computer, and the work
laptop still came out better —
[observation](../../02-observations/2026-08-29-computer-swap-fixed-monitor.md). That removes the
environmental confounds, which were the largest ones.

What remains unaddressed: the comparison was **unblinded**, of **unknown repetition count**,
with **no recorded baselines**, and expectation points in the direction of the result. Task
type, session length, and time of day were also not matched — a work session and a test session
are different things. So the remaining gap is rigour, not environment.

If the premise is false, a large amount of effort is currently pointed in the wrong direction —
so this is worth spending real test budget on, and worth doing **early**.

## Cost

| | |
| --- | --- |
| Money | $0 |
| Time | Several sessions across at least a week |
| **Pain** | **Medium** — requires deliberate screen exposure, but no more than a normal week |
| Risk | Could destabilise a currently-working setup, psychologically as much as practically |

## Procedure

Do the free parts first; only escalate if they are inconclusive.

### Stage 1 — retrospective, zero pain

Reconstruct from memory, calendars, or any existing log: is there a correlation between
work-laptop-heavy days and migraine level? Weekends and holidays are natural low-screen
controls. Answer questions A1–A5 in [../../00-context/open-questions.md](../../00-context/open-questions.md)
before anything else.

### Stage 2 — reconstruct the swap test that already happened, zero pain

Before spending any new exposure, get the details of the existing swap result down on paper:
how many times it was run, which computers were involved, whether it was ever run back and
forth, whether sweetie knew which machine was active, and what the baselines were. See
questions A1–A5 in [../../00-context/open-questions.md](../../00-context/open-questions.md).

If it turns out to have been run several times, in both directions, with consistent results,
the premise is in much better shape than it looks and Stage 3 can be narrowed or skipped.

### Stage 3 — blinded, repeated comparison, medium pain

The environmental controls are already in place, so this stage only needs to add **blinding and
repetition**. Both machines on the same monitor via the same cable, Matt switching the input
without telling sweetie which is which, matched content and session length, rated with
[../../05-protocols/subjective-rating-scale.md](../../05-protocols/subjective-rating-scale.md).
Several trials on separate days, gated on an acceptable baseline. Follow
[../../05-protocols/ab-test-protocol.md](../../05-protocols/ab-test-protocol.md).

Blinding is genuinely hard here — the two machines' desktops look different, and wallpaper,
window layout, cursor behaviour, font rendering, and fan noise all leak. Standardise what you
can (identical wallpaper, identical browser window at identical size, identical content, both
machines already booted and warm) or accept a partially-blinded result and label it honestly.

Note the awkward tension: the *point* of the desktop is that its rendering looks different — the
Start menu text is visibly bad. If sweetie can tell the machines apart by looking at them, that
is itself informative, but it also means true blinding may be impossible. If so, prefer content
that renders identically on both (a full-screen image, a single browser window) so the leak is
minimised.

## How to undo it

Nothing persistent is changed. If a session goes badly, stop; the cost is a migraine, not a
broken configuration.

## Success criteria

Set the threshold before starting: **the work laptop counts as genuinely better only if it
rates better under matched conditions across at least three separate sessions on days with an
acceptable baseline.**

Three outcomes, all useful:

1. **Confirmed** — the matching strategy is sound; continue.
2. **Refuted** — the work laptop is not actually better; stop matching it and re-derive the
   target from instrument measurements and the Moto G instead.
3. **The remaining confounds explain it** — the environmental ones are already controlled, so
   this would mean task type, session length, time of day, or expectation. Redirect toward
   matching those, and toward the non-graphics factors (posture, ambient lighting, session
   length) that remain cheap to change and are currently untracked.

## Results

*Not yet run.*
