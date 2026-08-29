# Rolling-shutter flicker test (Pixel 8)

Detect temporal flicker in a screen or lamp using a phone camera. **Zero pain cost** — no
exposure required — so this should be run on everything before any subjective test.

## How it works

A CMOS sensor exposes the image row by row rather than all at once. If the light source is
modulating faster than the frame rate, different rows are exposed at different points in the
modulation cycle, and the flicker appears as **dark bands rolling through the frame**. A
constant source (daylight, incandescent, DC-dimmed LED) shows an even image.

## What it can and cannot tell you

**Can:** whether flicker is present; rough comparison between two sources under identical
settings; whether flicker changes with brightness setting.

**Cannot:** the actual frequency (banding aliases badly with frame rate and shutter speed), or
modulation depth. **Never quote a frequency from this method.** For numbers, we need the Opple
Light Master.

## Procedure

Consistency matters more than optimal settings — the whole value is in comparing across
devices and dates.

1. **Fix the camera settings and record them.** Manual mode if available. Note frame rate,
   shutter speed, ISO. Use the same settings for every device you intend to compare.
   - Start with the highest slow-motion frame rate available (240 fps).
   - A **fast shutter speed** (short exposure per row) makes banding far more visible. If the
     camera app allows manual shutter, this is the single most important setting.
2. **Darken the room.** Ambient light washes out the banding.
3. **Fill the screen with a flat mid-grey or white image.** A blank text editor or a solid
   colour page works. Mid-grey is often more revealing than white, since some panels behave
   differently away from full output.
4. **Frame the screen** so it fills most of the view. Hold steady; a tripod or propping the
   phone helps.
5. **Pan the camera slowly during the shot.** Motion across a flickering source turns temporal
   modulation into visible spatial stripes and often reveals flicker that a static shot misses.
6. **Sweep the brightness.** Record at 100%, ~50%, and the lowest usable setting. **PWM usually
   gets worse as brightness drops**, so a screen that looks clean at full brightness may be
   badly modulated at the setting it is actually used at. Record the setting it is normally
   used at, specifically.
7. **Repeat for each display mode** worth testing: HDR on/off, each picture preset, VRR on/off.

## Controls — run these every session

Filming a known-good and a known-bad source in the same session tells you whether your settings
are actually capable of detecting flicker that day.

- **Known good:** daylight through a window, or an incandescent bulb. Should show no banding.
- **Known bad:** a cheap LED bulb known to be a trigger. Should show obvious banding.
- **Reference:** the **Moto G 2025**, our clearest tolerated device. Every other screen should
  be compared against this rather than against an abstract standard.

## Recording results

- Save video to `07-data/measurements/YYYY-MM-DD-<device>/`, or note where it is stored if the
  files are too large to commit (see [../07-data/README.md](../07-data/README.md)).
- Write an observation file with: camera settings, brightness settings tested, banding
  present/absent at each, and how it compares to the controls.
- Update the device's file in `01-inventory/devices/`.

## Caveat

**Do not review footage on the Pixel 8's own OLED screen in front of sweetie.** Transfer it to
a computer or a known-tolerable display.
