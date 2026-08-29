# Instructions for Claude sessions in this repo

## What this repo is

A long-running research log for making electronic screens usable for a person with
severe photosensitive migraine ("sweetie" throughout; use they/them). Read
[README.md](README.md) and [STATUS.md](STATUS.md) first. `initial-problem.txt` is the
original brief, kept verbatim — do not edit it.

## Working norms

- **This is a research log, not a codebase.** Prose quality matters. Write so that a
  non-technical reader (sweetie) can follow the parts that concern them.
- **Never invent an observation.** Only write into `02-observations/` things that were
  actually reported to you in this session or that you read elsewhere in the repo. If
  you are speculating, it belongs in `03-research/` or an intervention's hypothesis.
- **Cite research.** Anything in `03-research/` needs a source link and a retrieval date.
  Vendor and forum claims about flicker are frequently wrong; say when a claim is
  unverified.
- **Mark confidence.** Use High / Medium / Low explicitly rather than hedging in prose.
- **Test budget is real.** Any suggestion that requires sweetie to look at a screen
  costs a migraine. Before proposing one, ask whether an instrument (rolling-shutter
  video, Opple Light Master, config dump) could answer the same question. See
  [05-protocols/test-budget.md](05-protocols/test-budget.md).
- **Update STATUS.md** whenever an intervention changes status, a belief's confidence
  changes, or a major observation lands. Update the `Last updated` date.
- **Answered questions migrate.** When a question in
  `00-context/open-questions.md` is answered, move the answer into the appropriate
  context or inventory file and strike the question from the list.

## Conventions

- Dates are ISO: `2026-08-29`. Convert relative dates ("last spring") before writing.
- Filenames are kebab-case. Observations are `YYYY-MM-DD-short-slug.md`.
- Every directory has a `README.md` explaining what belongs in it. Read it before adding
  a file there.
- Templates are `_template-*.md` and are copied, not edited, unless improving the
  template itself.
- Interventions change status by `git mv` between `04-interventions/{proposed,active,adopted,retired}/`
  so that the lifecycle is visible in git history. Update the `Status` field in the
  file's front matter in the same commit.

## Scripts

`06-scripts/` is meant to be runnable on a fresh machine, possibly by a Claude Code
install on a box that has never seen this repo before. Therefore:

- Every script starts with a comment block: what it does, what it changes, how to undo it.
- **Any script that changes system state must have a documented revert path.** Prefer
  scripts that dump/report state over scripts that mutate it.
- Never mutate system settings on a machine without saying exactly what will change
  and getting confirmation first. A misconfigured display here is not a broken build,
  it is a migraine.

## Privacy

Contains personal health information. Keep the repo private. Do not add real names,
employer names, addresses, or medical record identifiers. Do not send repo contents to
third-party services beyond what the user has explicitly set up.
