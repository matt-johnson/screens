# Display settings worksheet

**Copy this file once per machine**, name it
`data/measurements/YYYY-MM-DD-<machine>-display-settings.md`, and fill in the blanks.

**No scripts required. Everything here is read off a GUI.** Nothing below changes any setting —
this is a pure reading pass. Safe on a work machine.

> **Work laptop: use this worksheet only.** Do not run the dump script or anything else
> executable on it — corporate policy. Reading values off built-in Windows screens is fine.
> On the desktop, run [`../../scripts/windows/dump-display-config.ps1`](../../scripts/windows/dump-display-config.ps1)
> *as well* (elevated), for the extra detail.

---

## Before you start

- [ ] Both machines driving **the same monitor** through **the same cable** and **the same port**.
- [ ] Monitor set to the **same picture mode and brightness** for both — write down what it is,
      and don't change it between machines.
- [ ] Note anything you had to change to make the setups match.

**Machine:** ______________________  (work laptop / desktop / other)
**Date:** ______________________
**Monitor + cable + port used:** ______________________________________________
**Monitor picture mode / brightness:** ________________________________________

---

## 1. Windows Advanced display  ← the important one

**Settings → System → Display → Advanced display**

If two displays are attached, use the dropdown at the top to select the **external monitor**,
not the laptop's internal panel.

| Field | Value |
| --- | --- |
| Display selected | |
| Desktop resolution | |
| **Active signal resolution** | |
| Refresh rate | |
| **Bit depth** | |
| **Colour format** | |
| Colour space | |

Two things to watch for:

- If **desktop resolution ≠ active signal resolution**, scaling is happening in between.
- **Colour format** is the single most important value on this page. Anything other than `RGB`
  means chroma subsampling, which degrades text specifically.

📷 *Screenshot this page.*

---

## 2. HDR settings

**Settings → System → Display → HDR**

| Setting | Value |
| --- | --- |
| Use HDR | on / off / not supported |
| Auto colour management (Windows 11) | on / off / not present |
| HDR video streaming | on / off / n.a. |

📷 *Screenshot.*

---

## 3. Display scaling

**Settings → System → Display**

| Setting | Value |
| --- | --- |
| Scale (%) | |
| Display resolution | |
| Multiple displays / duplicate / extend | |

---

## 4. Intel Graphics Command Center

Install from the Microsoft Store if absent (**skip on the work laptop if you cannot install
software — the Windows pages above cover most of it**).

**Display → General:**

| Setting | Value |
| --- | --- |
| Resolution | |
| Refresh rate | |
| **Colour depth** | |
| **Colour format / pixel format** | |
| Scaling / maintain aspect ratio | |

**Display → Colour** (exact tab name varies by driver version):

| Setting | Value |
| --- | --- |
| **Quantisation / input range** (Full vs Limited) | |
| Colour enhancement — application controlled or driver? | |
| Brightness / contrast / gamma / hue / saturation | |
| Sharpness | |

**System → Power** (or Display → Power, depending on version):

| Setting | Value |
| --- | --- |
| Display Power Saving / DPST | on / off / not present |
| Panel Self Refresh | on / off / not present |
| Enhanced power saving | on / off / not present |

📷 *Screenshot each page.*

---

## 5. The monitor's own OSD  ← the ground truth

Press the monitor's menu button and find its **Information** / **Signal** page.

This is the most trustworthy source available: it reports what the monitor is **actually
receiving**, independent of Windows, the driver, and any vendor tooling. Not all monitors show
more than resolution and refresh rate — record whatever it does show.

| Field | Value |
| --- | --- |
| Input / source | |
| Resolution | |
| Refresh rate | |
| Colour format (if shown) | |
| Bit depth (if shown) | |
| HDR status (if shown) | |

Also record these monitor settings, since they must agree with what the PC is sending:

| Setting | Value |
| --- | --- |
| **HDMI black level / input range** (Full vs Limited vs Auto) | |
| Picture mode | |
| Brightness | |
| Contrast | |
| Overdrive / response time | |
| Adaptive sync / FreeSync | |
| Any eco / adaptive brightness / ambient sensor | |

📷 *Photograph the OSD pages.*

---

## 6. Text rendering

**Search "Adjust ClearType text" in the Start menu.**

| Setting | Value |
| --- | --- |
| ClearType enabled | yes / no |
| Ever run the tuner on this machine? | |

📷 **Also take a high-magnification photo of identical text on both machines** — same Start
menu, or the same web page at the same zoom. Get close, fill the frame, use the same camera
settings for both. This is the baseline for the zero-exposure iteration loop in
[`../../interventions/proposed/match-link-parameters.md`](../../interventions/proposed/match-link-parameters.md),
and it is the cheapest evidence in the whole project — Matt can judge it, so it costs nobody a
migraine.

---

## 7. Anything else you noticed

*Free text. Anything that looked different, odd, or that you had to change to get the two
machines into the same state. Write it down even if it seems irrelevant — we do not know which
axis matters yet.*

---

## Comparison

Fill this in once both machines are done. **The differences are the whole point** — the swap
observation says something about the source computer must differ, so an all-identical result is
itself a significant finding.

| Parameter | Work laptop | Desktop | Same? |
| --- | --- | --- | --- |
| Colour format | | | |
| Bit depth | | | |
| Quantisation / input range | | | |
| Active signal resolution | | | |
| Refresh rate | | | |
| HDR | | | |
| Auto colour management | | | |
| Scaling % | | | |
| ClearType | | | |
| Display power saving | | | |
| Intel colour enhancement | | | |
| Monitor black level setting | | | |

**Differences found:**

1.
2.
3.

**Next:** for each difference, either open an intervention or write down why it can be
dismissed. Then go to
[`../../interventions/proposed/match-link-parameters.md`](../../interventions/proposed/match-link-parameters.md).
