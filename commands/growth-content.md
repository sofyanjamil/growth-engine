---
description: Generate a 30-day Instagram content campaign (3 stories + 1 carousel + 1 post + 1 reel per day = 180 pieces by default) with virality scoring and SEO-baked captions. Requires market-validate to have run first.
argument-hint: "[--days N] [--lang he,ar,en] [--reset-voice] [--target-users N] [--target-impressions N]"
---

# /growth-content — content generation only

Invoke the `content-month` skill on the current codebase.

## Pre-flight

Verify `./growth/references/{icp.md, positioning.md, competitors.md}` exist. If any are missing, abort with:

> "Market validation must run before content generation. Run `/growth-market` first, or `/growth` for the full pipeline."

## Arguments

`$ARGUMENTS`

| Flag | Default | Meaning |
|---|---|---|
| `--days N` | 30 | Campaign length in days |
| `--lang <list>` | (ask) | Output language(s) — comma list (`he`, `ar`, `en`, or combos) |
| `--reset-voice` | off | Re-run voice ingestion (Phase A) even if voice.md exists |
| `--target-users N` | 2500 | Conversion target — tunes CTA aggressiveness |
| `--target-impressions N` | 1000000 | Reach target — tunes virality-score floor |

## Flow

1. Pre-flight check (see above).
2. If `--lang` not supplied, `AskUserQuestion` for language(s).
3. Invoke `content-month` skill via the `Skill` tool. Pass through all flags.
4. The skill runs voice ingestion (Phase A — if voice.md missing or `--reset-voice` set), calendar skeleton (Phase B), parallel content fan-out via 4 `content-week-writer` agents (Phase C), and assembly (Phase D).
5. Print summary:

```
✓ Content generation complete

Pieces:           <N> total over <days> days
Bucket ratio:     trust XX% / engagement XX% / product XX%   (target: 60/30/10)
Virality:         avg X.X, min X, max X
Top 3 pieces:     <day-NN-type> (score X), <day-NN-type> (X), <day-NN-type> (X)
Below-floor:      <N> pieces flagged for review

Open:
  ./growth/02-content/dashboard.html      ← calendar grid
  ./growth/02-content/calendar.md         ← human-readable summary
  ./growth/02-content/calendar.json       ← index for automation
  ./growth/02-content/per-day/day-NN.json ← per-day detail
  ./growth/02-content/report.md           ← stats + flags

Next:
  /growth-seo       — generate 5-pillar SEO pages
  /growth           — run the full pipeline (if you haven't already)
```
