# Glossary

Shared vocabulary so that observations and research mean the same thing to everyone,
including a future Claude session or a Linux box being configured from these files.

## Temporal modulation (flicker)

**PWM (Pulse Width Modulation)** — Backlight dimming by switching the LEDs fully on and off
very rapidly and varying the on-time. Lower brightness usually means a *longer off period*,
so **dimming the screen typically makes PWM worse, not better**. Frequencies range from a
few hundred Hz to tens of kHz.

**Flicker-free / DC dimming** — Backlight brightness controlled by varying current instead of
switching. What we want. "Flicker-free" is a marketing term with no enforced definition;
verify it.

**Flicker index / modulation depth (percent flicker)** — Modulation depth is
`(max − min) / (max + min)` of luminance over one cycle. Flicker index additionally accounts
for waveform shape. A 20 kHz backlight at 100% modulation depth is not automatically safe.
Report both frequency *and* depth — frequency alone is meaningless.

**Temporal dithering (FRC, Frame Rate Control)** — Faking colour depth the panel or GPU
cannot natively display by alternating a pixel between two nearby values across successive
frames. An "8-bit" panel is often 6-bit + FRC; a "10-bit" pipeline is often 8-bit + FRC. The
result is per-pixel flicker at frame rate, invisible to most people and reported as
intolerable by many photosensitive people. **Can originate in the GPU, the display driver,
the panel timing controller, or the OS compositor** — which is why it is hard to eliminate.

**Spatial dithering** — Static noise pattern to fake colour depth. No temporal component, so
generally a much smaller concern for us, though it contributes to "image noise".

**BFI (Black Frame Insertion) / backlight strobing** — Motion-blur reduction by blanking the
backlight each frame. Deliberate, severe flicker. Must be off.

## Rendering and OS

**Subpixel antialiasing (ClearType on Windows)** — Uses the R/G/B subpixels to smooth text,
producing coloured fringes on glyph edges. A plausible contributor to "the start menu text
looks bad" and independently testable.

**Compositor** — The OS layer that assembles windows into the final frame (DWM on Windows;
Mutter, KWin, or a Wayland compositor on Linux). It can introduce its own dithering, colour
conversion, and frame timing.

**Colour management / ICC profile** — A wrong or aggressive profile forces per-pixel value
remapping, which can *create* dithering where none existed.

**HDR / auto colour management (ACM)** — On Windows, enabling these changes the whole
composition pipeline, usually adding tone mapping and often dithering. Strong suspect.

**Variable refresh rate (VRR / FreeSync / G-Sync)** — Refresh rate varies with content.
Introduces frame-timing irregularity and, on some panels, brightness flicker at varying rates.

## Instruments

**Rolling shutter test** — A phone camera's CMOS sensor scans line by line. Filming a screen
or lamp at high frame rate reveals temporal modulation as dark banding. Detects flicker
qualitatively and cheaply; poor at quantifying it. See
[../05-protocols/rolling-shutter-pwm-test.md](../05-protocols/rolling-shutter-pwm-test.md).

**Opple Light Master** — Inexpensive handheld meter reporting flicker frequency, flicker
index, modulation depth, illuminance, CCT and CRI. Under consideration for purchase. Its
value here is that **it moves testing from sweetie's nervous system to an instrument.**

## Project-specific terms

**Test budget** — The limited number of subjective screen exposures available, measured in
migraines. See [../05-protocols/test-budget.md](../05-protocols/test-budget.md).

**Zero-pain test** — Any test that produces evidence without sweetie looking at a screen:
config dumps, instrument measurement, video analysis. Always exhaust these first.
