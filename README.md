# screens

A long-running, structured investigation into making electronic screens usable for
someone with severe photosensitive migraine.

This repo is the shared memory of that investigation. It exists because the problem
is expensive to test (every test costs a real migraine), long-running (years so far),
and spread across many devices, operating systems, and settings. Without a written
record we re-run tests we have already run and forget results we have already paid for.

## Start here

| If you want to… | Go to |
| --- | --- |
| Know where things stand right now | [STATUS.md](STATUS.md) |
| Understand the problem from scratch | [00-context/](00-context/) |
| Know what hardware we have and its verdict | [01-inventory/](01-inventory/) |
| Log something we noticed | [02-observations/](02-observations/) |
| Read up on the technical background | [03-research/](03-research/) |
| See what we're changing and testing | [04-interventions/](04-interventions/) |
| Run a test the same way we ran it last time | [05-protocols/](05-protocols/) |
| Configure a machine | [06-scripts/](06-scripts/) |
| Find raw measurements | [07-data/](07-data/) |

The original problem statement, kept verbatim as a source document, is
[initial-problem.txt](initial-problem.txt).

## How the repo works

Four kinds of writing, deliberately kept apart:

- **Observations** are things that happened. Dated, atomic, append-only, never
  edited to change their meaning. Cheap to write — write them even when they seem
  trivial or contradictory. This is the raw evidence layer.
- **Research** is what is known in general, from documentation, papers, forums, or
  vendor specs. Not specific to us. Always cite the source.
- **Interventions** are things we deliberately change, each with a hypothesis, a
  test plan, and a verdict. They move through directories as their status changes:
  `proposed/` → `active/` → `adopted/` or `retired/`.
- **Context** is stable background: who we're optimizing for, what triggers what,
  what the words mean. Slow-moving, edited in place.

Everything else (inventory, protocols, scripts, data) supports those four.

## Ground rules

1. **Separate observation from inference.** In an observation, record what happened.
   Put your interpretation in a clearly labeled "Interpretation" section, and be
   willing to be wrong about it later.
2. **Record negative results.** "We tried X and it made no difference" is one of the
   most valuable things in this repo, because it stops us buying X again.
3. **Every test costs pain.** Do not propose a subjective test that could have been
   an objective measurement. See [05-protocols/test-budget.md](05-protocols/test-budget.md).
4. **Nothing is settled because it feels settled.** The work laptop being "fine" is a
   hypothesis, not a fact. Mark confidence levels honestly.
5. **Date everything.** Use ISO dates (`2026-08-29`). Convert "last spring" to a date
   when you write it down.

## Privacy

This repo contains detailed personal health information about a specific person.
**Keep the GitHub repository private.** Do not paste its contents into services that
retain data, and do not add real names, addresses, employer names, or medical record
identifiers.
