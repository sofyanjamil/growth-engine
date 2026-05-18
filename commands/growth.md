---
description: End-to-end growth — market research + 30-day Instagram campaign + 5-pillar SEO/AI-SEO for the current codebase. Outputs sidecar to ./growth/ then optionally wires SEO into the codebase. Add --auto for fully unattended execution (no prompts, all decisions auto-inferred).
argument-hint: "[--auto] [--days N] [--depth lean|standard|deep] [--md-only] [--lang he,ar,en] [--no-wire] [--url https://...]"
---

# /growth — end-to-end growth orchestrator

Run the full 3-phase growth pipeline on the current codebase.

## Arguments

User input (may be empty): `$ARGUMENTS`

Parse `$ARGUMENTS` for these flags. All are optional. Defaults applied where absent.

| Flag | Default | Meaning |
|---|---|---|
| `--auto` | off | **Unattended mode**. No prompts anywhere in the pipeline. All decisions auto-inferred with assumptions logged. Implies `--no-wire`. See "Auto mode contract" below. |
| `--days N` | 30 | Campaign length |
| `--depth lean\|standard\|deep` | `standard` | SEO page volume |
| `--md-only` | off | Suppress research HTML |
| `--lang <list>` | (ask, or auto-detect under `--auto`) | Output language(s). Comma list. |
| `--no-wire` | off | Skip the final auto-wire-to-codebase prompt |
| `--url <url>` | (auto) | Override live URL detection |
| `--brief "..."` | (none) | Supplement codebase detection with a 1-paragraph product brief |
| `--target-users N` | 2500 | Conversion target |
| `--target-impressions N` | 1000000 | Reach target |

## Auto mode contract (`--auto`)

When `--auto` is set, the entire pipeline runs without **any** user prompt. Every decision point uses auto-inferred defaults with the assumption recorded in `./growth/01-research/research.md` under a top-level `## Auto-mode assumptions` section.

| Decision point | Interactive default | Auto-mode behavior |
|---|---|---|
| Language | Ask via AskUserQuestion | Auto-detect from locale files (`messages/*.json`, `locales/**`, `i18n/**`). If none found, scan README + hero copy with simple language heuristic. Fall back to English. Log: "Inferred lang=X from <source>." |
| Existing `./growth/` directory | Ask reuse/overwrite/abort | **Overwrite**. Wipe and rerun all 3 phases. Log: "Overwrote existing `./growth/` from <mtime>." |
| Market-validate Socratic Q&A | Ask 5–10 gap questions | Skip. Sub-skill uses only auto-detected values. Log: "Skipped Socratic Q&A in auto mode — used inferred ICP/pricing/competitors." |
| Voice ingestion sample-paste | Ask user for 3–5 sample sentences | Skip. Use auto-extracted voice profile from repo copy only. Mark `voice.md` with `auto_mode: true` header and `confirmation: pending` so user can refine later. |
| Voice ingestion taboos | Ask "tones to AVOID?" | Use a conservative default taboo set: no Duolingo/bro-marketer hype, no fake urgency, no emoji-spam openings, no AI-tell phrases. Log applied taboos in `voice.md`. |
| Final wire-up prompt | Ask yes/preview/skip | Implicit `--no-wire`. Print: "Auto mode complete. Run `/growth-wire` later when ready to apply SEO pages to codebase." |

Auto mode is **resumable**. After the run, you can:
- Inspect `./growth/01-research/research.md` § `Auto-mode assumptions` to see what was inferred.
- Edit `./growth/references/voice.md` to refine the auto-extracted voice profile.
- Re-run `/growth-content --reset-voice` to regenerate content after voice refinements.
- Run `/growth-wire` when you're ready to wire SEO into the codebase.

## Flow

### 0. Pre-flight

1. Confirm you are in a project directory. If the current dir looks empty (no `package.json`, no `README*`, no `.git`, no `src/`):
   - **Interactive**: warn and confirm before proceeding.
   - **`--auto`**: abort with a clear error ("No project signals found at <cwd>. Auto mode requires at least one of: package.json, README*, .git, src/."). Do not proceed silently on an empty dir.
2. **Existing `./growth/`**:
   - **Interactive**: prompt reuse / overwrite / abort (per "Behavior rules" below).
   - **`--auto`**: overwrite without prompting. Record prior mtime for the auto-mode log.
3. Read all relevant codebase signals:
   - `Read` README.md (root + any others if linked).
   - `Read` package.json (if present) for `name`, `description`, `homepage`, `keywords`, dependencies.
   - `Glob` `.planning/**/*.md` — if present, sample the most recent PROJECT.md and ROADMAP.md.
   - `Glob` for `pricing.{md,json,ts,tsx}`, `tiers.*`, `plans.*`.
   - `Glob` for locale files: `messages/*.json`, `locales/**`, `i18n/**`.
   - `Read` `src/app/page.tsx` / `src/pages/index.*` / `index.html` (whichever exists) for hero copy.
4. **Live URL detection**:
   - If `--url` supplied, use it.
   - Else check `package.json` `homepage`, then `.env.example` / `.env.production` for `*_SITE_URL`-style vars, then any URL in `README.md` that looks like a product URL.
   - If found, `WebFetch` it (fail soft — don't block on failure).
5. **Language**:
   - If `--lang` supplied, use it.
   - **Interactive**: `AskUserQuestion` with options [auto-detect from codebase, English only, Hebrew only, Hebrew + English, other].
   - **`--auto`**: auto-detect from locale files (`messages/*.json` keys, `locales/**` dir names, `i18n/**`). If none found, infer from README + hero copy (script detection: Hebrew chars → he, Arabic chars → ar, else en). Fall back to English. Log the decision + source in `research.md` § Auto-mode assumptions.

### 1. Phase 1 — Market validation

Invoke the `market-validate` skill via the `Skill` tool.

Pass through these args: `--md-only` (if user set it), `--brief` (if set), `--url` (if set), `--auto` (if set).

The skill:
- Performs the adaptive Socratic Q&A internally **unless `--auto`** — in which case it skips Q&A and uses only auto-inferred values, recording every inferred fact in `research.md` § Auto-mode assumptions.
- Runs all 8 frameworks.
- Writes `./growth/01-research/{research.md, research.html, verdict.json}`.
- Writes shared `./growth/references/{icp.md, positioning.md, competitors.md}`.

After it completes, print a 3-line summary: verdict, score, one-sentence rationale.

### 2. Phase 2 — Content generation

Invoke the `content-month` skill via the `Skill` tool.

Pass through: `--days`, `--lang`, `--target-users`, `--target-impressions`, `--auto` (if set).

The skill:
- Runs voice ingestion (first run only — writes `./growth/references/voice.md`). **Under `--auto`**, ingestion runs from repo copy only, skips sample-paste + taboos prompts, applies the conservative default taboo set, and marks `voice.md` with `auto_mode: true` + `confirmation: pending`.
- Builds the day-by-day calendar skeleton.
- Spawns 4 parallel `content-week-writer` agents.
- Writes `./growth/02-content/{calendar.json, calendar.md, dashboard.html, per-day/day-NN.json × N, report.md}`.

After it completes, print 4-line summary: total pieces, bucket ratio actual, average virality score, top 3 piece IDs by score.

### 3. Phase 3 — SEO + AI-SEO

Invoke the `seo-engine` skill via the `Skill` tool.

Pass through: `--depth`, `--lang`, `--auto` (if set).

The skill:
- Performs free keyword research.
- Generates 5-pillar pages per `--depth`.
- Writes `./growth/03-seo/{pages/, llms.txt, llms-full.txt, sitemap.xml, robots.txt, WIRE-UP.md}`.
- Updates `./growth/references/keywords.md`.
- Has no user prompts of its own, so `--auto` is a pass-through no-op here.

After it completes, print 3-line summary: pages by pillar, detected framework, suggested wire-up steps.

### 4. Wrap-up + optional wire-up

Print a final summary block:

```
✓ growth-engine pipeline complete

Phase 1 — Research:  ./growth/01-research/   (verdict: <PROCEED|PIVOT|KILL>, score: X.X/10)
Phase 2 — Content:   ./growth/02-content/    (<N> pieces, virality avg: X.X)
Phase 3 — SEO:       ./growth/03-seo/        (<N> pages across 5 pillars, framework: <detected>)

References:          ./growth/references/    (icp, voice, positioning, competitors, keywords)

Open:
  ./growth/01-research/research.html         ← market analysis dashboard
  ./growth/02-content/dashboard.html         ← content calendar
  ./growth/03-seo/WIRE-UP.md                 ← codebase integration plan
```

Then:

- **If `--auto` is set** (implies `--no-wire`): print "Auto mode complete. Run `/growth-wire` later when ready to apply SEO pages to codebase." Do NOT prompt. Exit.
- **Else if `--no-wire` is set**: print "Skipping wire-up. Run `/growth-wire` later to apply." Exit.
- **Else**: `AskUserQuestion`:
  > "Auto-wire SEO pages into the codebase now? (yes / preview / skip)"
  - **yes** → invoke `/growth-wire` immediately.
  - **preview** → `Read` `./growth/03-seo/WIRE-UP.md` and display it without applying anything; offer to invoke `/growth-wire` afterwards.
  - **skip** → end. Print: "Run `/growth-wire` later to apply."

## Behavior rules

- **Fail-soft on external fetches**: WebFetch / WebSearch failures should never abort the run. Log them in `./growth/01-research/research.md` § Sources as `[fetch failed: <url>]` and proceed.
- **Idempotency**:
  - **Interactive mode**: If `./growth/` already exists, prompt: "Existing ./growth/ detected. Reuse references / overwrite / abort?"
    - Reuse references → skip Phase 1 (use existing icp.md, positioning.md, competitors.md) and run Phases 2-3 only.
    - Overwrite → wipe `./growth/` and rerun all 3 phases.
  - **Auto mode**: Overwrite without prompting. Record the prior `./growth/` mtime in the new `research.md` § Auto-mode assumptions.
- **Token budget awareness**: A full run is heavy. If user has set Sonnet, fine. If on Opus, warn about cost on entry (suppressed in `--auto`). (The skill itself can be content-aware about model choice via memory if available.)

## On error

If any phase aborts (e.g. user cancels, required reference missing, repeated regeneration failures):
- Preserve all artifacts already written.
- Print clear instructions to resume from that phase (`/growth-market`, `/growth-content`, `/growth-seo`).
- Do NOT delete partial outputs.
