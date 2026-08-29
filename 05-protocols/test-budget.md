# The test budget

**The scarcest resource in this project is not money or time. It is the number of times sweetie
can look at a possibly-bad screen.**

Every subjective test costs a migraine. Migraines are cumulative, they invalidate subsequent
tests, and they are the thing we are trying to prevent. Treat exposure as a budget that is
spent, and spend it deliberately.

## Before proposing any subjective test, answer these

1. **Could an instrument answer this instead?** Rolling-shutter video, a flicker meter, a config
   dump, frame-by-frame video analysis. If yes, do that instead. No exceptions.
2. **Could Matt answer it from memory?** Years of history are unrecorded. Check
   [../00-context/open-questions.md](../00-context/open-questions.md) first.
3. **Could Matt take the exposure instead?** He can look at screens freely. Anything about
   *rendering* — text quality, banding, dithering artefacts, colour fringing — is often visible
   to a non-photosensitive observer, especially with a camera and a magnifier.
4. **What will we do differently depending on the outcome?** If the answer is "nothing", or if
   both outcomes lead to the same next step, don't run it.
5. **Is the test even capable of resolving the question?** If onset latency is hours (unknown —
   see open question 20), a ten-minute A/B is measuring noise and costing real pain.

## Gating rule

**Do not run a subjective test on a day when the baseline is already bad.** On a bad day every
screen is a trigger, so the test yields no information while still costing pain. Record the
baseline before starting and abort if it is above the agreed threshold.

Agree that threshold in advance, once, and write it here:

> **Threshold: TBD** — decide with sweetie. Suggested starting point: do not test above 4/10.

## Spacing rule

Allow full recovery between tests, or results contaminate each other. Minimum spacing depends
on recovery time, which is currently unknown (open question 21). Until it is known, assume at
least a full day, and prefer separate days for each arm of a comparison.

## Sequencing rule

Run tests in this order, always:

1. **Free evidence** — config dumps, existing knowledge, published panel measurements.
2. **Instrument evidence** — flicker measurement, rolling-shutter video, frame analysis.
3. **Matt-observed evidence** — rendering artefacts visible to a non-photosensitive observer.
4. **Sweetie-observed evidence** — last, narrow, and pre-specified.

## Abort criteria

Every session must have an agreed stop signal, decided beforehand. If there is a reliable
pre-pain warning sign (open question 23), that is the abort trigger and finding it is worth
real effort — it would make every future test dramatically cheaper.

**Sweetie can stop any test at any time for any reason, and a stopped test is a valid result,
not a wasted one.** Record it.
