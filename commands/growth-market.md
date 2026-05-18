---
description: Run market validation only — 8 frameworks against the current codebase, produces verdict + score + research narrative + dashboard HTML + shared ICP/positioning/competitors references.
argument-hint: "[--md-only] [--url https://...] [--brief \"...\"]"
---

# /growth-market — market validation only

Invoke the `market-validate` skill on the current codebase.

## Arguments

`$ARGUMENTS`

| Flag | Default | Meaning |
|---|---|---|
| `--md-only` | off | Suppress research HTML output |
| `--url <url>` | (auto) | Override live URL detection |
| `--brief "..."` | (none) | Supplement codebase detection with a 1-paragraph product brief |

## Flow

1. Pre-flight: confirm project dir, do codebase signal scan (README, package.json, .planning/, pricing files, locales, hero copy).
2. Live URL detection (per `--url` or auto-detect from package.json `homepage`, .env files, README links).
3. Invoke the `market-validate` skill via the `Skill` tool. Pass through flags.
4. After completion, print summary:

```
✓ Market validation complete

Verdict:  <PROCEED | PIVOT | KILL>
Score:    X.X / 10
Top risk: <one-line>
Top opp:  <one-line>

Open:
  ./growth/01-research/research.md
  ./growth/01-research/research.html   (unless --md-only)
  ./growth/01-research/verdict.json

References written for downstream skills:
  ./growth/references/icp.md
  ./growth/references/positioning.md
  ./growth/references/competitors.md

Next:
  /growth-content   — generate 30-day Instagram campaign
  /growth-seo       — generate 5-pillar SEO pages
  /growth           — run both remaining phases
```
