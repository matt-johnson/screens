# Opple Light Master — flicker meter

- **Type:** instrument
- **Status:** **not yet acquired** — under consideration
- **Cost:** roughly $30–60 depending on model

## Why it is worth buying

It converts an expensive test into a free one. Right now the only way to evaluate a screen is
to have sweetie look at it, which costs a migraine and yields one noisy bit of information.
A flicker meter measures the same underlying physical property with no exposure at all.

Given that ~$2k has already gone on devices with a low hit rate, spending ~$50 on the
instrument that improves the hit rate of every future purchase is the most obviously
justified spend available.

## What it measures

- Flicker frequency (Hz)
- Flicker index and modulation depth (percent flicker) — **the number the Pixel 8 cannot give us**
- Illuminance (lux)
- CCT and CRI

Reads out over Bluetooth to a phone app.

## Known limitations

- Its sampling rate bounds the highest flicker frequency it can resolve; very high-frequency
  PWM may be under-reported. Check the spec of the specific model before trusting a
  "no flicker" reading.
- It measures **total light output**, so it characterises the backlight. It cannot see temporal
  dithering, which is a per-pixel content effect that largely averages out over the measured
  area. Dithering needs a different method.
- CRI/CCT are probably not relevant to us, but they are free.

## Intended use once acquired

1. Baseline every screen and lamp in the house, building a reference library in
   [../../07-data/measurements/](../../07-data/measurements/).
2. Measure the **Moto G 2025** and the **work laptop** to define what "good" looks like
   numerically.
3. Measure the external monitor across its full brightness range, to find whether it is
   flicker-free only above some threshold.
4. Screen any candidate purchase in-store or inside the return window, before it is ever used.

## Related

- [../../00-context/open-questions.md](../../00-context/open-questions.md) Q35
