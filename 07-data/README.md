# 07 — Data

Raw measurements and captured media.

```
measurements/     config dumps, flicker meter readings, exported CSVs
video-analysis/   outputs of frame analysis (metrics, plots) — not the source video
```

## Rules

- **Name by date and subject:** `2026-08-29-work-laptop-display-config.txt`.
- **Never edit a raw capture.** Derived or cleaned versions get a new filename.
- **Every data file needs a companion observation** in `02-observations/` saying what it is and
  what conditions produced it, or it becomes unreadable within a month.

## Large files

Video is too large for git and is **not committed**. Store it outside the repo and record the
location and a checksum in the observation file. Commit only the *derived* results — extracted
luminance traces, frame-difference metrics, plots, and a representative still frame or two.

Config dumps, meter readings, and CSVs are small and should be committed — they are the record
that lets a comparison run six months from now mean anything.
