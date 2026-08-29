# External monitor

- **Type:** monitor
- **Status:** in use
- **Verdict:** tolerable
- **Verdict confidence:** medium — verified as broadly OK when driven by the *work laptop*,
  which is itself an unverified reference.

## Identity

| Field | Value |
| --- | --- |
| Make / model | **TODO** |
| Panel type | **TODO** |
| Resolution / refresh | **TODO** |
| Firmware version | **TODO** |
| Backlight dimming | Selected as low-flicker — verify independently |

## Configuration of note

**TODO:** current brightness, picture mode, overdrive/response-time setting, any "eco" or
adaptive-brightness feature, HDR mode, VRR/FreeSync state.

Two things worth checking specifically:

- Many "flicker-free" monitors are only flicker-free above a brightness threshold, or in some
  picture modes but not others. Record the brightness it is actually run at.
- Adaptive/ambient brightness features re-introduce modulation and should be off.

## Verdict rationale

Deliberately selected for low flicker and confirmed acceptable on the work laptop. It is
therefore **probably not the culprit** in the desktop's failure — but "same monitor, different
source" changes the signal reaching the panel (bit depth, colour format, refresh timing), so
it is not fully exonerated.

## Related

- [../../00-context/open-questions.md](../../00-context/open-questions.md) Q9, Q16
