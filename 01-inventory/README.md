# 01 — Inventory

Every screen, light, and instrument we own or have owned, with its configuration and its
verdict. One file per device in [devices/](devices/).

**Why this exists:** we have spent ~$2k on scattershot devices. This directory is what stops
us buying the same thing twice or forgetting that we already rejected something.

## Rules

- **Do not delete a device file when the device is gone.** Set `Status: disposed` or `returned`
  and keep it. A device we got rid of is still evidence.
- **Measure before returning anything.** A rolling-shutter video, an EDID dump and a config dump
  take under an hour, cost no exposure, and preserve most of a device's evidential value after
  the hardware is gone. We already lost the same-model laptop comparison this way — see
  [devices/personal-laptop-same-model.md](devices/personal-laptop-same-model.md).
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

| Device | Role | Verdict |
| --- | --- | --- |
| [work-laptop.md](devices/work-laptop.md) | Reference "good" computer | tolerable (unverified) |
| [personal-laptop-same-model.md](devices/personal-laptop-same-model.md) | Rejected and **returned** — control no longer available | bad |
| [desktop-iris-xe.md](devices/desktop-iris-xe.md) | The machine we're trying to fix | bad |
| [external-monitor.md](devices/external-monitor.md) | Deliberately chosen low-flicker | tolerable |
| [phone-moto-g-2025.md](devices/phone-moto-g-2025.md) | Daily driver; our clearest positive | good |
| [phone-iphone-lcd.md](devices/phone-iphone-lcd.md) | Good → unusable after iOS 26; **cannot downgrade** | bad |
| [instrument-pixel-8.md](devices/instrument-pixel-8.md) | Rolling-shutter flicker camera | instrument |
| [instrument-opple-light-master.md](devices/instrument-opple-light-master.md) | Flicker meter (not yet acquired) | instrument |

Copy [_template-device.md](_template-device.md) to add one.
