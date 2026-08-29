# Scripts

Runnable helpers, written so they can be used on a machine that has never seen this repo —
including by a fresh Claude Code install on a new box, pointed at these files.

```
linux/      configuration and inspection for Linux systems
windows/    the same for Windows (PowerShell)
analysis/   video and measurement analysis (frame differencing, flicker extraction)
```

## Rules

Because a misconfigured display here is not a broken build but a migraine:

1. **Every script starts with a header comment**: what it does, what it changes, how to undo it,
   and whether it needs admin/root.
2. **Prefer read-only.** A script that *reports* state is safer and usually more useful than one
   that changes it. Inspection scripts are the backbone of the zero-pain testing strategy.
3. **Anything that mutates system state must print exactly what it will change and ask for
   confirmation**, unless explicitly run with a `--yes` style flag.
4. **Every mutation needs a documented revert**, ideally a companion script or a saved
   before-state dumped to `data/measurements/`.
5. **Name the intervention.** If a script implements an intervention, link its file in the header
   so the reason is never separated from the action.
6. Keep them dependency-light. Assume a fresh OS install with nothing extra.

## Written

| Script | Purpose |
| --- | --- |
| [`windows/dump-display-config.ps1`](windows/dump-display-config.ps1) | Read-only dump of display state: monitor identity and raw EDID, GPU driver versions, HDR/advanced-colour registry state, colour profile associations, ClearType and scaling, Intel driver key, display power settings. **Untested on Windows** — report errors rather than working around them. Does *not* capture negotiated colour format or bit depth; read those from the GUI per [`../protocols/reading-link-parameters.md`](../protocols/reading-link-parameters.md). |

## Wanted

Not yet written; roughly in priority order:

| Script | Purpose |
| --- | --- |
| `linux/dump-display-config.sh` | The Linux equivalent: EDID via `edid-decode`, `xrandr`/`wlr-randr` state including the `Broadcast RGB` and `max bpc` properties, kernel modesetting parameters, compositor in use, GPU driver. |
| `linux/set-intel-dithering.sh` | Control Intel GPU dithering on Linux, with a documented revert. |
| `analysis/frame-diff.py` | Frame-by-frame difference metrics on captured video — quantify how much of the frame changes between frames, to characterise the Blue Prince motion result. |
| `analysis/flicker-from-video.py` | Extract per-row/per-frame luminance from rolling-shutter footage, to get more out of the Pixel 8 than eyeballing. |
