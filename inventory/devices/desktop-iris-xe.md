# Desktop (Intel Iris Xe) — the machine under investigation

- **Type:** small-form-factor desktop
- **Status:** in use
- **Verdict:** bad
- **Verdict confidence:** high
- **Purchased:** **TODO**

## Identity

| Field | Value |
| --- | --- |
| Make / model | **TODO** |
| CPU | **TODO** — determines which Iris Xe generation |
| GPU | Intel Iris Xe Graphics, deliberately matched to the work laptop |
| OS | Windows Enterprise (chosen for access to policy-gated settings) |
| OS build | **TODO** |
| GPU driver version | Deliberately pinned to match the work laptop — exact version **TODO** |
| Display output | Driven to the external monitor; cable and port varied without noticed effect |

## Verdict rationale

Built explicitly to replicate the tolerable work-laptop setup: same GPU family, same driver
version, same Windows edition, driving a monitor already verified as broadly OK on the work
laptop. **It still triggers migraines.**

Specific observation: **text in the Start menu is visibly bad** — noticeable to Matt, not only
to sweetie. That is an objective-ish rendering artefact and a concrete lead worth chasing
(candidates: ClearType/subpixel rendering, scaling, colour management, dithering).

## The interesting inference

Everything nominally matched, and the outcome still differs. So the difference lies in
something *not* matched. Candidates, roughly in order of suspicion:

1. OS/display settings not covered by "same driver version" (HDR/ACM, colour profile,
   ClearType, scaling, refresh rate).
2. Dithering behaviour differing despite matching driver versions (different default
   pipeline for an external display vs. an internal panel; different bit depth negotiated
   over the cable).
3. The link itself — bit depth / colour format (RGB vs YCbCr, 8-bit vs 10-bit vs "12-bit")
   negotiated differently than the work laptop negotiates.
4. Non-graphics confounds: desk, monitor height, viewing distance, ambient light, session
   length.
5. The premise is wrong and the work laptop is not actually fine.

## Configuration of note

Not yet dumped. ditherig.exe has **not** been run on this machine yet (noting that the work
laptop appears fine *without* it).

Next action: read the link parameters per
[../../protocols/reading-link-parameters.md](../../protocols/reading-link-parameters.md) and
apply [../../interventions/proposed/match-link-parameters.md](../../interventions/proposed/match-link-parameters.md).

## Related

- [../../interventions/proposed/config-diff-work-vs-desktop.md](../../interventions/proposed/config-diff-work-vs-desktop.md)
