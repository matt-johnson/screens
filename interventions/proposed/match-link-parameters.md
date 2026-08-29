---
id: match-link-parameters
status: proposed
created: 2026-08-29
updated: 2026-08-29
devices: [desktop-iris-xe, work-laptop, external-monitor]
pain_cost: none (iteration) / low (final confirmation)
reversible: yes
---

# Force the desktop's link parameters to match the work laptop's

## Hypothesis

The desktop and the work laptop negotiate different link parameters — colour format,
quantisation range, or bit depth — into the same monitor over the same cable. Forcing the
desktop to match the laptop will remove the resulting colour conversion, and with it the
dithering and text degradation that conversion causes.

## Rationale

The swap observation constrains the difference to the source computer, and the machines already
match on GPU family, driver version, and Windows edition. Link negotiation is one of the few
things that can still differ under those constraints, and it differs *routinely* between a
laptop and a small-form-factor desktop even with identical drivers — the platforms expose
different default preferences to the driver.

The mechanism is concrete rather than hand-wavy:

- **YCbCr instead of RGB** subsamples chroma. Text is high-frequency, high-chroma-contrast
  content, so it degrades first and most visibly. This matches "the Start menu text is visibly
  pretty bad" better than any other single hypothesis we have.
- **A quantisation range mismatch** (source Full, display expecting Limited or vice versa)
  forces every pixel value to be rescaled. Rescaling produces values that do not land on
  representable levels, and the standard fix for that is **dithering** — which is precisely the
  mechanism we already suspect.
- **A bit-depth mismatch** requires the GPU to bridge the gap, again typically by dithering.

## The key advantage: this iterates at zero pain cost

**"The Start menu text looks bad" is visible to Matt.** That gives us an objective-enough proxy
that does not require sweetie to look at anything. So this intervention can be iterated freely:
change a parameter, photograph the same text at high magnification, compare. Only once text
rendering is objectively fixed — or once we have exhausted the parameters — does anyone need to
spend test budget.

This is the pattern we should be looking for in every intervention: **find the observer who can
be exposed for free.**

## Cost

| | |
| --- | --- |
| Money | $0 |
| Time | An afternoon |
| **Pain** | **None** for the iteration loop; low for the final confirmation |
| Risk | Low. Every change below is a display setting, reversible in the same UI. Worst case is a blank screen until Windows reverts after 15 seconds, or a reboot into safe mode. |

## Procedure

### Step 1 — read both machines first

Follow [`../../protocols/reading-link-parameters.md`](../../protocols/reading-link-parameters.md)
on the work laptop and the desktop, driving the same monitor over the same cable. **Do not skip
straight to changing settings** — without the "before" state we cannot tell whether a change did
anything, and we lose the diff that motivated this whole intervention.

Capture a **high-magnification photo of identical text on both machines** (same Start menu, same
browser page at the same zoom). This is the baseline for the iteration loop.

### Step 2 — apply the levers, one at a time

After each change: re-read the link parameters, re-photograph the text, compare. Record each
step even when nothing changes.

In descending order of suspicion:

1. **Colour format → RGB.** Intel Graphics Command Center → Display. If it is on any YCbCr mode,
   this is the most likely culprit and the first thing to change.
2. **Quantisation / input range → Full.** IGCC. Match whatever the laptop reports. Note that the
   monitor may also have its own input-range or "HDMI black level" setting in its OSD — these
   must agree, and a mismatch at *either* end causes the rescale.
3. **Colour depth → 8-bit.** IGCC. If the desktop is outputting 10-bit into a panel that is
   natively 8-bit, the GPU is dithering to bridge that. Check the monitor's EDID for its native
   depth.
4. **HDR off, and Auto Colour Management off.** Settings → System → Display → HDR. ACM in
   particular forces a colour-managed, tone-mapped composition path.
5. **Intel display power saving off** — DPST / Display Power Saving / Panel Self Refresh in
   IGCC, plus adaptive brightness in the power scheme. These modulate backlight and content
   deliberately.
6. **Intel image enhancement off** — sharpness, contrast enhancement, colour enhancement, film
   mode. Set colour to "Application controlled" where offered.
7. **ClearType**: test both states. Run the ClearType tuner, and separately try disabling font
   smoothing entirely. Subpixel antialiasing puts coloured fringes on glyph edges by design, and
   it interacts badly with chroma subsampling — so if step 1 found YCbCr, fix that *first*, then
   revisit this.

### Step 3 — if the parameters already match

Then this hypothesis is wrong, which is a genuinely useful result. Record it and move to:

- **ditherig.exe** on the desktop. Note the caveats: it works by writing Intel GPU registers,
  it was written for older Intel generations and **may not apply to Xe at all**, and its effect
  does not survive driver reload, sleep, or resume. Treat it as a diagnostic experiment, not a
  fix — and note that the work laptop is apparently acceptable *without* it, which argues the
  real difference lies elsewhere.
- **Linux.** The i915 driver exposes these as first-class, inspectable DRM properties —
  `Broadcast RGB` (Automatic / Full / Limited) and `max bpc`, both settable via `xrandr --set`
  and readable via `--prop`. That is strictly better than Windows for this investigation: the
  state is auditable, scriptable, and reproducible rather than buried in a vendor GUI that moves
  between driver versions. **If this intervention gets stuck on "we cannot tell what Windows is
  actually doing", that is the argument for the dual boot**, and this file is the evidence for it.

## How to undo it

Every change is a display setting, reversible in the same UI that set it. Before starting, run
the dump script and commit its output — that is the written "before" state. If a change produces
no image, Windows reverts automatically after ~15 seconds if you do not confirm; failing that,
boot into safe mode and reset.

## Success criteria

Decided in advance:

- **Primary, zero-pain:** the two machines report identical link parameters, and the
  high-magnification text photo from the desktop becomes indistinguishable from the laptop's.
- **Secondary, low-pain:** only after the primary criterion is met, a short subjective check
  under [`../../protocols/ab-test-protocol.md`](../../protocols/ab-test-protocol.md).
- **Failure:** parameters match, text looks identical, and the desktop still triggers. That
  would be an important result — it would rule out the whole rendering-and-link hypothesis and
  redirect toward the GPU's actual dithering behaviour, or back to the premise that the work
  laptop is genuinely better.

Note the asymmetry worth remembering: **matching the laptop is not necessarily optimal.** RGB /
Full range / 8-bit / no HDR is the generally-correct target regardless of what the laptop does,
so if the laptop turns out to be on something odd, prefer the correct configuration over the
matching one and record that you did.

## Results

*Not yet run.*
