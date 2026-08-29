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

That is a textbook motivated-reasoning risk, and the belief has never been tested. It is also
confounded several ways: the work laptop is used at a different desk, for different tasks, out
of obligation (so pushing through is normal), and possibly at different session lengths and
times of day.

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

### Stage 2 — remove the obvious confounds, low pain

Establish whether the difference is the *machine* or the *situation*:

- Drive the **external monitor from the work laptop, at the desktop's desk, in the same chair,
  at the same height, in the same ambient light**, for a session of the same length and type as
  a typical desktop session.
- Then the reverse where possible.

If the work laptop is still clearly better under matched conditions, the difference is in the
machine. If the advantage disappears, the difference was the environment — which given the
strong cervicogenic component (see
[../../00-context/person-profile.md](../../00-context/person-profile.md)) is entirely plausible
and would redirect the whole project.

### Stage 3 — blinded comparison, medium pain

Only if Stages 1–2 are inconclusive. Both machines on the same monitor, Matt switching the
input without telling sweetie which is which, matched content and session length, rated with
[../../05-protocols/subjective-rating-scale.md](../../05-protocols/subjective-rating-scale.md).
Several trials on separate days, gated on an acceptable baseline. Follow
[../../05-protocols/ab-test-protocol.md](../../05-protocols/ab-test-protocol.md).

Blinding is genuinely hard here — the two machines' desktops look different, and boot times,
wallpaper, and cursor behaviour all leak. Design for that explicitly (identical wallpaper,
identical browser window, identical content) or accept a partially-blinded result and say so.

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
3. **The environment explains it** — redirect effort toward desk setup, posture, viewing
   distance, ambient lighting, and session length, which are cheap to change and currently
   entirely untracked.

## Results

*Not yet run.*
