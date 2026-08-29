# Open questions

The brief says: *"This has been a years long experience so there are almost certainly things
I already know that I have not said. There are likely tests that have been done that I have
forgot to mention."* Extracting that is the highest-value, **zero-pain** action available.

**How to use this file:** answer inline, or in bulk in a scratch file — accuracy matters more
than formatting. When a question is answered, move the substance into the right context or
inventory file and delete the question here. Partial answers and "I don't remember" are both
useful; "I don't remember" tells us to stop reasoning as if we know.

Ordered by expected value.

---

## A. The load-bearing assumption

The entire "match the work laptop" strategy rests on the work laptop being tolerable, and the
brief already flags this as possibly wishful thinking.

1. What does a heavy work-laptop day actually look like for sweetie's migraine level compared
   to a day with no screens at all? Is there any log, calendar, or memory that could separate
   these?
2. Has the work laptop ever been used for a long stretch on a non-work task (i.e. without the
   confound of "I had to push through because it was work")?
3. Is the work laptop typically used with the external monitor, on its internal panel, or both?
   If both — is one clearly better?
4. Does sweetie's own confidence in "the work laptop is fine" differ from Matt's?
5. Is the work laptop at a different desk, height, chair, or viewing distance than the new
   desktop? Given the strong cervicogenic component, this could be the whole difference and
   has nothing to do with graphics.

## B. Exact hardware and software identity

Needed for any driver- or panel-level research. Precision matters here — model families ship
multiple panels.

6. Work laptop: exact make, model, model number, and if obtainable the **panel model** (on
   Windows: `Get-WmiObject WmiMonitorID -Namespace root\wmi`, or Linux `edid-decode`).
7. Same for the personal laptop of the same model that came with the worse panel. **Do we still
   have it?** A known-bad machine is a valuable control and should not be sold.
8. New desktop: exact make/model, CPU (which generation of Iris Xe), RAM, and whether the GPU
   is truly identical silicon to the work laptop's or just the same marketing name.
9. External monitor: make, model, firmware version, and which of its picture modes / overdrive
   / "eco" settings are currently set.
10. Exact Windows build numbers on each machine (`winver`), and exact Intel graphics driver
    versions (`Get-WmiObject Win32_VideoController`).
11. The old iPhone: exact model, and is it still around? A device that went from good to
    unusable via a pure software change is an extremely valuable test subject.

## C. Prior tests we may have forgotten

12. What has already been tried on the *work* laptop that made things worse? Anything that
    breaks it tells us what matters.
13. Has ditherig.exe ever been run on any machine, including the old personal laptop? With what
    result?
14. Which specific LEDs in the house are fine and which are bad? Any brand or type pattern?
    (Cheap to answer, and an at-home flicker reference set is useful for calibrating instruments.)
15. Have refresh rate changes (60 vs 75 vs 120 Hz) ever been tried, on any device?
16. Has brightness been varied systematically? At what brightness is the external monitor run?
    (Relevant because many monitors are flicker-free only above a brightness threshold.)
17. Have night light / blue light filter / f.lux-style settings ever been tried, and did they
    help, hurt, or do nothing?
18. Roughly what makes up the ~$2k of devices already bought? Even a rough list prevents us
    re-recommending something already rejected.
19. Are there any devices that were surprisingly *good* besides the Moto G — a specific TV,
    e-reader, tablet, projector, or older monitor?

## D. Characterising the effect

20. **Latency:** how long from starting to look at a bad screen until symptoms appear? Seconds,
    minutes, or hours? This determines whether short A/B tests are even valid, and is probably
    the single most important unknown for designing every future test.
21. **Recovery:** how long to return to baseline after a bad exposure? This sets the minimum
    spacing between tests.
22. Is the effect cumulative across a day, or threshold-based?
23. Does the badness present as pain immediately, or is there a warning sign first (eye strain,
    nausea, visual disturbance, aversion)? A pre-pain warning sign would let us abort tests
    early and dramatically cheapen testing.
24. Does viewing distance change anything? Does peripheral vision matter — is a bad screen off
    to the side still bad?
25. Does looking at a bad screen through one eye only change anything? (Relevant given the
    binocular vision disorder — it would separate a binocular-fusion mechanism from a
    photosensitivity one.)
26. Are dark mode and light mode meaningfully different?
27. Is there any difference between static content and scrolling? Between scrolling and
    smooth-scrolling?

## E. Environment and confounds

28. What is the ambient lighting during screen use? Are the room lights themselves flickering
    LEDs, making every screen test also a lighting test?
29. Any daily or seasonal pattern to baseline migraine level that would confound A/B tests run
    on different days?
30. Does the VOC/air-quality work from the earlier sessions interact with this? Is air quality
    at the desk controlled?
31. How is the "badness of the screen" rating currently produced — a number, a comparison, a
    gut feel? We should formalise it once, up front, and use the same scale forever. See
    [../05-protocols/subjective-rating-scale.md](../05-protocols/subjective-rating-scale.md).

## F. Practical constraints

32. Is the work laptop modifiable at all, or is it locked down by IT? Can we even read its
    settings? (Reading is usually fine; changing may not be.)
33. Is dual-booting the new desktop acceptable, or would a second cheap machine for Linux
    experiments be preferable so the Windows install stays untouched as a control?
34. Who does the physical setup work — Matt only, or is sweetie comfortable running scripts?
    This affects how the scripts in `06-scripts/` should be written.
35. Has the Opple Light Master been ordered? Which model?
