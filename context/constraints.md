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

See [../protocols/test-budget.md](../protocols/test-budget.md) for how to apply this.

## The measurement gap

**We do not have an instrument that is known to correlate with the trigger.** This is the
central methodological problem of the project, and it is worth stating plainly because it
quietly undermines otherwise-sensible plans.

What we can measure well:

- **PWM backlight flicker** — genuinely measurable, by rolling-shutter video (presence) and by
  a flicker meter (frequency and modulation depth). On this axis we are in good shape.

What we cannot currently measure:

- **Temporal dithering.** A per-pixel, content-dependent effect. A flicker meter integrates
  light over an area and will mostly average it away. Detecting it needs high-speed
  pixel-level capture, and we have no validated method.
- **"Image noise" in general** — the thing that makes the desktop's Start menu text look bad.
  Partly visible to the naked eye, not currently quantified.
- **Whatever else is actually going on.** Devices differ in ways not obviously visible, and we
  do not know the full list of relevant axes.

And the deeper problem: **even for the things we can measure, we have not established that the
measurement predicts sweetie's response.** Two devices could have identical flicker profiles
and different outcomes. The only validated instrument we have is sweetie's own response, which
is precisely the expensive one.

### What follows from this

1. **Do not treat a clean instrument reading as a pass.** "No flicker detected" means "not this
   mechanism", not "this screen is fine". More precisely: **an instrument can condemn a device
   but never clear one**, because there are probably several independent sufficient causes. See
   [../protocols/instrument-validation.md](../protocols/instrument-validation.md).
2. **Build a battery, not a metric.** Do not look for the one measurement that predicts the
   response. Accumulate cheap screens, each covering one variable, and require a candidate to
   pass all of them. A test covering four of five causes would reject most bad devices for free
   — enormously valuable — while still never certifying one as good.
3. **Prefer differential tests over absolute ones.** We are much better placed to answer "what
   differs between these two configurations" than "is this configuration good", and the swap
   result gives us exactly that kind of question.
4. **Capture identifiers, not just measurements** — see below.

## Money

Money is available for things with a high likelihood of helping. The constraint is not budget
but **hit rate**: roughly $2k has already gone on scattershot devices with essentially one
clear win (the Moto G 2025). So:

- Prefer instruments over devices. An instrument (Opple Light Master) improves every future
  decision; a device is one more coin flip.
- Prefer purchases that come with a testable hypothesis written down *before* the purchase.
- Prefer returnable purchases, and note the return window in the intervention file.
- Before recommending any purchase, check `inventory/` — we may already own it or have
  already rejected it.

## Technical

- **Comfortable with:** most Linux distros, dual-booting, driver surgery, registry editing,
  command-line tooling. Both people are experienced with computers.
- **Requirements of the machine are minimal:** browser and text editor. Games are a
  nice-to-have, explicitly not urgent.
- **The work laptop is under corporate security policy.** We cannot run Claude on it, and should
  not run non-trivial scripts on it either. **Reading values off built-in Windows GUI screens is
  fine**, so every procedure that must touch the work laptop has to have a script-free path —
  see [../protocols/worksheets/display-settings-worksheet.md](../protocols/worksheets/display-settings-worksheet.md).
  Assume we can read its configuration by eye but may not be able to change it.
- Windows Enterprise is in use on the desktop specifically so that policy-gated settings are
  reachable. Don't propose solutions that require Home-edition workarounds.

## Non-negotiable

- The prism glasses are part of the optical system. Tests are run with them on.
- Nothing that risks making the *work* laptop unusable — it is both a working setup and our
  most important control.
