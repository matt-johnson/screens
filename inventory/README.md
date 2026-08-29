# Inventory

Every screen, light, and instrument we own or have owned, with its configuration and its
verdict. One file per device in [devices/](devices/).

**Why this exists:** we have spent ~$2k on scattershot devices. This directory is what stops
us buying the same thing twice or forgetting that we already rejected something.

## Rules

- **Do not delete a device file when the device is gone.** Set `Status: disposed` or `returned`
  and keep it. A device we got rid of is still evidence.
- **Capture identifiers before returning anything** — EDID dump, panel model, driver version,
  config dump, plus a rolling-shutter video. Takes under an hour and costs no exposure.

  Note the honest limitation: **this is not "measuring the trigger", because we have no
  instrument known to correlate with it** (see
  [../context/constraints.md](../context/constraints.md#the-measurement-gap)). Devices often
  are not obviously different to the naked eye, and our one solid metric — PWM — is only one
  axis of several.

  The value is different and narrower: **identifiers let us join a device to knowledge we do
  not have yet.** If we later learn that a particular panel is 6-bit+FRC, or that some metric
  turns out to separate good devices from bad ones, a recorded panel model lets us apply that
  retroactively to a device we no longer own. Without it, the device becomes permanently
  uninformative. The returned laptop is the near-miss: the hardware is gone, but because
  sweetie thought to note the panel model, it is probably still recoverable from their records —
  and a panel model alone is enough to look up published PWM figures and native bit depth.
  Cheap insurance against future knowledge, not a substitute for a metric we lack.
- Devices that were rejected are the most valuable entries. Record *why*, precisely.
- Record the **panel model**, not just the laptop model. Model families ship multiple panels —
  that is exactly how the second laptop went wrong.
- Instruments (the Pixel 8, an Opple Light Master) live here too, since their capabilities and
  limitations bound what we can measure.

## Verdict scale

| Verdict | Meaning |
| --- | --- |
| `good` | Used regularly without clearly triggering |
| `tolerable` | Usable but with cost, or unverified-but-apparently-fine |
| `bad` | Reliably triggers |
| `unknown` | Not yet assessed |

## Current devices

Comfort ratings are 0–10, **higher is better** — see
[../protocols/subjective-rating-scale.md](../protocols/subjective-rating-scale.md).

| Device | Role | Verdict |
| --- | --- | --- |
| [work-laptop.md](devices/work-laptop.md) | Reference "good" computer | tolerable (unverified) |
| [personal-laptop-same-model.md](devices/personal-laptop-same-model.md) | Rejected and **returned** — control no longer available | bad |
| [desktop-iris-xe.md](devices/desktop-iris-xe.md) | The machine we're trying to fix | bad |
| [external-monitor.md](devices/external-monitor.md) | Deliberately chosen low-flicker | tolerable |
| [phone-moto-g-2025.md](devices/phone-moto-g-2025.md) | Daily driver; our ceiling | **9–9.5** |
| [phone-iphone-lcd.md](devices/phone-iphone-lcd.md) | 8–9 → **4–5** after iOS 26; cannot downgrade | **4–5** |
| [matt-laptop-oled.md](devices/matt-laptop-oled.md) | Matt's machine; OLED, barely used by sweetie | unknown, **[3–10]** |
| [instrument-pixel-8.md](devices/instrument-pixel-8.md) | Rolling-shutter camera; also our floor anchor (obvious PWM) | instrument / **<3** |
| [instrument-opple-light-master.md](devices/instrument-opple-light-master.md) | Flicker meter (not yet acquired) | instrument |

Copy [_template-device.md](_template-device.md) to add one.
