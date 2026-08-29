# Reading display link parameters (Windows)

How to find out what a computer is actually sending over the cable. **Zero pain cost** — no
exposure required, nothing is changed, and it is safe on an IT-managed machine.

Run this on **both** the work laptop and the desktop, driving **the same monitor over the same
cable**, and diff the results.

## What we are looking for

Four parameters. Any of them can differ between two computers driving the same display, and
each has a plausible route to the symptoms:

| Parameter | Values | Why it matters |
| --- | --- | --- |
| **Colour format** | RGB / YCbCr 4:4:4 / 4:2:2 / 4:2:0 | Anything but RGB 4:4:4 subsamples chroma and requires colour-space conversion. Visibly degrades text — a direct candidate for "the Start menu text looks bad" |
| **Quantisation range** | Full (0–255) / Limited (16–235) | A mismatch between source and display forces every pixel value to be rescaled, and rescaling is what gets dithered |
| **Bit depth** | 6 / 8 / 10 / 12-bit per channel | If the GPU outputs a depth the panel does not natively have, something must dither to bridge the gap |
| **Colour space / HDR** | SDR / HDR, Auto Colour Management | Enabling HDR or ACM switches the whole composition pipeline to a managed, tone-mapped path |

## Method 1 — Windows Settings (easiest, start here)

**Settings → System → Display → Advanced display**, and select the external monitor.

This shows, per display:

- Desktop resolution and **active signal resolution** (if these differ, scaling is happening)
- Refresh rate
- **Bit depth**
- **Colour format**
- Colour space (SDR / HDR)

Screenshot it on both machines. This one page answers most of the question.

Also check **Settings → System → Display → HDR** on each machine: `Use HDR` and, on Windows 11,
`Auto colour management`. Both should be recorded, and both are suspects.

## Method 2 — Intel Graphics Command Center

Install from the Microsoft Store if not present. Under **Display**, look for **Color Depth**,
**Color Format** (or Pixel Format), and **Quantization Range**. Exact placement moves between
driver versions — check the General and Color tabs.

IGCC matters for two reasons: it sometimes exposes settings the Windows page does not, and it is
where these can be **changed** (see the matching intervention). Also record, while there:

- Any **image enhancement** features — sharpness, contrast enhancement, colour enhancement,
  film mode, "Enhanced" vs "Application-controlled" colour.
- **Display Power Saving** / DPST / Panel Self Refresh. These deliberately modulate backlight
  and content and should be off on both machines.

## Method 3 — the monitor's own OSD (the ground truth)

Many monitors have an **Information** or **Signal** page in their on-screen menu showing the
incoming signal: input, resolution, refresh rate, and sometimes colour format and bit depth.

**This is the most trustworthy source available**, because it reports what the display is
actually receiving rather than what the OS believes it is sending, and it is completely
independent of the OS, driver, and vendor tooling. If the monitor reports it, prefer it. Not all
monitors expose more than resolution and refresh rate — check ours.

## Method 4 — the dump script (for the record)

[`../scripts/windows/dump-display-config.ps1`](../scripts/windows/dump-display-config.ps1)
captures the surrounding state to a text file for committing and diffing: monitor identity and
raw EDID, driver versions, refresh rate, ClearType and font smoothing settings, HDR/ACM registry
state, and colour profile associations.

**It does not reliably capture the negotiated colour format or bit depth** — Windows does not
expose these through a stable scriptable interface, which is exactly why Methods 1–3 exist.
Use the script for everything around the link parameters, and the GUI for the link parameters
themselves.

## Recording

For each machine, into `data/measurements/YYYY-MM-DD-<machine>-display/`:

- Screenshot of Advanced display
- Screenshot of the relevant IGCC pages
- Photo of the monitor OSD info page
- Output file from the dump script

Then write the comparison into an observation, and update
[`../interventions/proposed/config-diff-work-vs-desktop.md`](../interventions/proposed/config-diff-work-vs-desktop.md).

**Record every difference, including ones that look irrelevant.** We do not know which axis
matters, and a difference noticed today is much cheaper than one rediscovered in six months.
