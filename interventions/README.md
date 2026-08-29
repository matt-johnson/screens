# Interventions

Things we deliberately change, each with a hypothesis, a test plan, and a verdict. This is
where the project actually makes progress.

## Lifecycle

An intervention is a single markdown file that **moves between directories** as its status
changes, so the lifecycle is visible in `git log --follow`.

```
proposed/  →  active/  →  adopted/
                      ↘   retired/
```

| Directory | Meaning |
| --- | --- |
| [proposed/](proposed/) | Written up, not yet tried. Has a hypothesis and a test plan. |
| [active/](active/) | Currently applied and under evaluation. |
| [adopted/](adopted/) | Evaluated positively, now part of the standard configuration. Should be reflected in `scripts/` so it can be reapplied on a new machine. |
| [retired/](retired/) | Tried and rejected, or superseded. **Never deleted** — the record of what didn't work is the point. |

Move with `git mv` and update the `status:` field in the same commit.

## Prioritising: cost, not just expected value

Because subjective tests cost migraines, rank proposals by **expected information gain per unit
of pain**, not by expected benefit alone. In practice this means a strict ordering:

1. **Zero-pain, high-information first.** Config dumps, EDID reads, instrument measurements,
   video analysis, asking Matt a question. These are free. Exhaust them completely.
2. **Reversible changes with an objective signal next.** If a change can be verified by
   instrument (flicker gone from the rolling-shutter footage), verify it that way before
   anyone looks at it.
3. **Subjective tests last**, and only when the zero-pain evidence has narrowed things down.

An intervention that requires a subjective test should say explicitly, in its file, why the
question could not be answered any other way.

## Change one thing at a time

Tempting to fix everything at once when tests are expensive. Resist it: a bundle that works
tells you nothing about which part worked, and you will carry all of it forever. The exception
is a deliberate **"kitchen sink" bundle** used as a *screening* test — if the bundle does
nothing, you have cheaply ruled out everything in it. If a bundle helps, bisect it.

## Find the free observer

The pattern worth hunting for in every intervention: **is there someone who can observe the
effect without being harmed by it?** Matt can look at screens freely, so any symptom visible to
him — text rendering, banding, colour fringing — can be iterated on at zero cost, with sweetie
brought in only for final confirmation.
[match-link-parameters.md](proposed/match-link-parameters.md) is the worked example: it turns
"the Start menu text looks bad" into a change-photograph-compare loop that costs nothing.

## Template

Copy [_template-intervention.md](_template-intervention.md).
