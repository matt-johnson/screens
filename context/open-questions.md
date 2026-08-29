# Open questions

The brief says: *"This has been a years long experience so there are almost certainly things
I already know that I have not said. There are likely tests that have been done that I have
forgot to mention."* Extracting that is the highest-value, **zero-pain** action available.

**Question IDs are stable.** They are section-letter plus number (A1, C3). Adding a question to
one section never renumbers another, so a reference written today still resolves in a year.
When a question is answered and removed, **retire its ID rather than reusing it.**

**How to use this file:** answer inline, or in bulk in a scratch file — accuracy matters more
than formatting. When a question is answered, move the substance into the right context or
inventory file and delete the question here. Partial answers and "I don't remember" are both
useful; "I don't remember" tells us to stop reasoning as if we know.

Ordered by expected value.

---

## A. The load-bearing assumption

The entire "match the work laptop" strategy rests on the work laptop being tolerable, and the
brief already flags this as possibly wishful thinking. A swap test with the monitor, cable and
desk held fixed already supports it —
[observation](../observations/2026-08-29-computer-swap-fixed-monitor.md) — but is unblinded
and of unknown repetition count. **These questions are about pinning down how much that swap
result can bear.**

- **A1.** **How many times has the computer swap actually been done?** Once, or several times?
- **A2.** **Was it ever run back and forth** (work laptop → desktop → work laptop)? A return to the
  better condition is much stronger evidence than a single transition.
- **A3.** **Which computers were in the comparison?** The brief says "other computers we've tested" —
  which ones, and did they all come out worse, or only some?
- **A4.** Did sweetie know which machine was driving the monitor at the time? (Presumably yes — worth
  confirming rather than assuming.)
- **A5.** Were the sessions matched in *length and task type*, or was the work laptop being used for
  work and the desktop for something else?
- **A6.** What does a heavy work-laptop day look like for migraine level compared to a day with no
  screens at all? Any log, calendar, or memory that separates these?
- **A7.** Has the work laptop ever been used for a long stretch on a **non-work** task, without the
  confound of "I had to push through because it was work"?
- **A8.** Does sweetie's own confidence in "the work laptop is fine" differ from Matt's?

## B. Exact hardware and software identity

Needed for any driver- or panel-level research. Precision matters here — model families ship
multiple panels.

- **B1.** Work laptop: exact make, model, model number, and if obtainable the **panel model** (on
  Windows: `Get-WmiObject WmiMonitorID -Namespace root\wmi`, or Linux `edid-decode`).
- **B2.** **What panel was in the returned same-model laptop?** Sweetie is believed to have
  recorded this — it is how the difference was spotted. Worth chasing: a panel model is enough
  to look up published PWM figures and native bit depth, which could name the property that
  matters, from a device we no longer own.
- **B3.** New desktop: exact make/model, CPU (which generation of Iris Xe), RAM, and whether the GPU
  is truly identical silicon to the work laptop's or just the same marketing name.
- **B4.** External monitor: make, model, firmware version, and which of its picture modes / overdrive
  / "eco" settings are currently set.
- **B5.** Exact Windows build numbers on each machine (`winver`), and exact Intel graphics driver
  versions (`Get-WmiObject Win32_VideoController`).
- **B6.** The iPhone: exact model, and what iOS version was it on immediately before updating to 26?

## C. Prior tests we may have forgotten

- **C1.** What has already been tried on the *work* laptop that made things worse? Anything that
  breaks it tells us what matters.
- **C2.** Has ditherig.exe ever been run on any machine, including the old personal laptop? With what
  result?
- **C3.** Which specific LEDs in the house are fine and which are bad? Any brand or type pattern?
  (Cheap to answer, and an at-home flicker reference set is useful for calibrating instruments.)
- **C4.** Have refresh rate changes (60 vs 75 vs 120 Hz) ever been tried, on any device?
- **C5.** Has brightness been varied systematically? At what brightness is the external monitor run?
  (Relevant because many monitors are flicker-free only above a brightness threshold.)
- **C6.** Have night light / blue light filter / f.lux-style settings ever been tried, and did they
  help, hurt, or do nothing?
- **C7.** *(answered 2026-08-29 — Reduce Motion was tried in autumn 2025 and was not enough.
  See the [observation](../observations/2025-10-00-iphone-reduce-motion-insufficient.md). ID
  retired; still open whether Reduce Transparency was tried separately.)*
- **C8.** Roughly what makes up the ~$2k of devices already bought? Even a rough list prevents us
  re-recommending something already rejected.
- **C9.** Are there any devices that were surprisingly *good* besides the Moto G — a specific TV,
  e-reader, tablet, projector, or older monitor?

## D. Characterising the effect

- **D1.** **Latency:** how long from starting to look at a bad screen until symptoms appear? Seconds,
  minutes, or hours? This determines whether short A/B tests are even valid, and is probably
  the single most important unknown for designing every future test.
- **D2.** **Recovery:** how long to return to baseline after a bad exposure? This sets the minimum
  spacing between tests.
- **D3.** Is the effect cumulative across a day, or threshold-based?
- **D4.** Does the badness present as pain immediately, or is there a warning sign first (eye strain,
  nausea, visual disturbance, aversion)? A pre-pain warning sign would let us abort tests
  early and dramatically cheapen testing.
- **D5.** Does viewing distance change anything? Does peripheral vision matter — is a bad screen off
  to the side still bad?
- **D6.** Does looking at a bad screen through one eye only change anything? (Relevant given the
  binocular vision disorder — it would separate a binocular-fusion mechanism from a
  photosensitivity one.)
- **D7.** Are dark mode and light mode meaningfully different?
- **D8.** Is there any difference between static content and scrolling? Between scrolling and
  smooth-scrolling?

## E. Environment and confounds

- **E1.** What is the ambient lighting during screen use? Are the room lights themselves flickering
  LEDs, making every screen test also a lighting test?
- **E2.** Any daily or seasonal pattern to baseline migraine level that would confound A/B tests run
  on different days?
- **E3.** Does the VOC/air-quality work from the earlier sessions interact with this? Is air quality
  at the desk controlled?
- **E4.** How is the "badness of the screen" rating currently produced — a number, a comparison, a
  gut feel? We should formalise it once, up front, and use the same scale forever. See
  [../protocols/subjective-rating-scale.md](../protocols/subjective-rating-scale.md).

## F. Practical constraints

- **F1.** Is the work laptop modifiable at all, or is it locked down by IT? Can we even read its
  settings? (Reading is usually fine; changing may not be.)
- **F2.** Is dual-booting the new desktop acceptable, or would a second cheap machine for Linux
  experiments be preferable so the Windows install stays untouched as a control?
- **F3.** Who does the physical setup work — Matt only, or is sweetie comfortable running scripts?
  This affects how the scripts in `scripts/` should be written.
- **F4.** Has the Opple Light Master been ordered? Which model?
