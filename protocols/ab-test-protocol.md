# A/B test protocol

How to run a comparison that is actually worth the migraine it costs.

## Before the test

1. **Check it passes the test budget rules** —
   [test-budget.md](test-budget.md). Most proposed tests should die here.
2. **Write the prediction down first**, in the intervention file, including what result would
   count as failure. A test whose success criteria are written afterwards can always be
   rationalised into a success.
3. **Change exactly one variable.** Everything else — desk, chair, monitor height, viewing
   distance, ambient light, content, session length, time of day — must be held constant.
   These are easy to forget and, given the cervicogenic component, may matter as much as the
   graphics setting under test.
4. **Decide the abort signal** and confirm sweetie is happy with it.
5. **Check the baseline** and abort if it exceeds the agreed threshold.

## Blinding

Blind wherever possible. Expectation effects are large in pain research generally, and here we
have already identified a specific motivated belief (that the work laptop is fine).

- Matt makes the change; sweetie does not know which condition is active.
- Watch for leaks: wallpaper, window layout, cursor size, font rendering that Matt can see,
  boot time, fan noise, the machine's physical position. Standardise all of it.
- Where blinding is genuinely impossible, **say so in the observation file** rather than
  pretending. A partially-blinded result is still worth having if it is labelled honestly.

## Ordering and repetition

- **Randomise order**, and if possible run each condition on separate days. Within a day, the
  second condition is always disadvantaged by accumulated exposure.
- **Repeat.** One trial cannot separate a real effect from day-to-day variation, and day-to-day
  variation here is large. Three sessions per condition is a reasonable minimum; fewer means
  the result should be labelled low confidence.
- Consider **A/B/A**: return to the original condition. If the effect doesn't come back, it
  wasn't the variable.

## During

- Record the start time, and note onset time if anything changes.
- Stop at the abort signal. A stopped test is a result — record it.

## After

- Rate using [subjective-rating-scale.md](subjective-rating-scale.md).
- Record immediately, before discussing. Discussion contaminates recall, and Matt's expectations
  will leak into sweetie's rating if they talk first.
- Write the observation file the same day.
- Update the intervention's Results section and, if a belief changed, `STATUS.md`.

## A note on statistics

With a handful of noisy trials, formal significance testing is not meaningful. Do not pretend
otherwise. What we can honestly claim is: consistent direction across repeated blinded sessions,
or not. Effects big enough to matter here — the Moto G, the iOS 26 regression — have been
obvious. **If an effect needs statistics to see, it is probably too small to be worth adopting**,
and the effort is better spent looking for a bigger one.
