# 03 — Research

What is known in general — from documentation, papers, vendor specs, and communities —
independent of our specific situation. Findings here feed hypotheses into
[../04-interventions/](../04-interventions/).

## Rules

- **Cite everything.** Source link plus retrieval date. Claims about flicker in forums and
  marketing copy are frequently wrong or imprecise.
- **Label claim strength:** `documented` (vendor/spec/peer-reviewed), `community consensus`,
  `single report`, `speculation`. Do not let speculation graduate silently.
- End every file with **"What this implies for us"** — otherwise research accumulates without
  changing anything.
- Prefer sources that give **numbers** (frequency, modulation depth, bit depth) over sources
  that give adjectives.

## Useful communities and references

- **LED Strain / photosensitivity communities** (e.g. `ledstrain.org`) — the most concentrated
  body of experience on exactly this problem, including practical notes on Intel dithering and
  per-model panel behaviour. Treat as `community consensus` at best; individual reports vary
  enormously and there is heavy selection bias.
- **Notebookcheck** panel reviews — publish measured PWM frequency and modulation depth per
  laptop model. `documented`, and unusually useful for us.
- **TFTCentral** monitor reviews — similar, for desktop monitors.

## Threads

*(none written yet)*

Suggested starting threads, roughly in priority order:

| Thread | Why |
| --- | --- |
| `intel-dithering-and-ditherig.md` | The most direct lead on the desktop; what ditherig actually changes and whether it applies to Iris Xe on this driver |
| `windows-display-settings.md` | Enumerate the OS-level settings worth diffing between the two machines |
| `linux-display-stack.md` | Whether a Linux setup gives better control over dithering and colour pipeline |
| `ios-26-rendering-changes.md` | Our one clean software-only regression; whatever changed there is a strong general lead |
| `motion-and-optical-flow.md` | The Blue Prince camera-motion result is a separate mechanism from flicker and is untouched so far |
| `tinted-lenses-and-photophobia.md` | Understanding why the pink prism glasses help may generalise (e.g. FL-41) |
| `panel-selection-criteria.md` | What to actually specify when buying, so the next purchase isn't a coin flip |

Copy [_template-research.md](_template-research.md) to start one.
