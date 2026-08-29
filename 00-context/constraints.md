# Constraints

What we are and are not willing to trade. Check proposals against this before writing them up.

## The binding constraint: testing costs pain

Every subjective test requires sweetie to look at a screen that is probably a migraine
trigger. This means:

- **Test throughput is very low.** Perhaps a small number of meaningful subjective tests per week.
- **Tests are invalid on bad days.** If a migraine is already bad, any screen is a trigger, so
  the test yields no information. Sessions must be gated on baseline state.
- **A failed test has a real cost**, so the expected information gain must justify it.
- **Therefore: exhaust every zero-pain test first.** Config dumps, instrument measurements,
  rolling-shutter video, and frame analysis cost nothing and should be fully mined before any
  subjective test is scheduled.

See [../05-protocols/test-budget.md](../05-protocols/test-budget.md) for how to apply this.

## Money

Money is available for things with a high likelihood of helping. The constraint is not budget
but **hit rate**: roughly $2k has already gone on scattershot devices with essentially one
clear win (the Moto G 2025). So:

- Prefer instruments over devices. An instrument (Opple Light Master) improves every future
  decision; a device is one more coin flip.
- Prefer purchases that come with a testable hypothesis written down *before* the purchase.
- Prefer returnable purchases, and note the return window in the intervention file.
- Before recommending any purchase, check `01-inventory/` — we may already own it or have
  already rejected it.

## Technical

- **Comfortable with:** most Linux distros, dual-booting, driver surgery, registry editing,
  command-line tooling. Both people are experienced with computers.
- **Requirements of the machine are minimal:** browser and text editor. Games are a
  nice-to-have, explicitly not urgent.
- The work laptop may be IT-managed; assume we can read its configuration but may not be able
  to change it.
- Windows Enterprise is in use on the desktop specifically so that policy-gated settings are
  reachable. Don't propose solutions that require Home-edition workarounds.

## Non-negotiable

- The prism glasses are part of the optical system. Tests are run with them on.
- Nothing that risks making the *work* laptop unusable — it is both a working setup and our
  most important control.
