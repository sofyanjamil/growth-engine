---
description: Generate 5-pillar SEO + AI-SEO content (/blog, /vs, /alternatives, /integrations, /glossary) with schema.org, llms.txt, sitemap, and codebase-specific WIRE-UP.md. Free keyword research via Google autosuggest + PAA + Reddit/Quora + competitor teardown.
argument-hint: "[--depth lean|standard|deep] [--pillars blog,vs,alternatives,integrations,glossary] [--lang en] [--no-llms-txt]"
---

# /growth-seo — SEO engine only

Invoke the `seo-engine` skill on the current codebase.

## Pre-flight

Verify `./growth/references/{icp.md, positioning.md, competitors.md}` exist. If any are missing, abort with:

> "Market validation must run before SEO generation. Run `/growth-market` first, or `/growth` for the full pipeline."

## Arguments

`$ARGUMENTS`

| Flag | Default | Meaning |
|---|---|---|
| `--depth lean\|standard\|deep` | `standard` | Page volume: lean=14, standard=30, deep=105 |
| `--pillars <list>` | all 5 | Restrict to specific pillars, e.g. `--pillars blog,vs` |
| `--lang <code>` | `en` | Content language for this run |
| `--no-llms-txt` | off | Skip `llms.txt` / `llms-full.txt` generation |

## Flow

1. Pre-flight check (see above).
2. Invoke `seo-engine` skill via the `Skill` tool. Pass through all flags.
3. The skill runs:
   - **Phase A** — free keyword research (Google autosuggest, PAA, Reddit/Quora, competitor teardown) → writes `./growth/references/keywords.md`.
   - **Phase B** — page generation per `--depth` and `--pillars` → writes `./growth/03-seo/pages/<pillar>/<slug>.{md,html}`.
   - **Phase C** — site-wide artifacts (`llms.txt`, `llms-full.txt`, `sitemap.xml`, `robots.txt`) and `WIRE-UP.md`.
4. Print summary:

```
✓ SEO generation complete

Pages by pillar:
  /blog:           N
  /vs:             N
  /alternatives:   N
  /integrations:   N
  /glossary:       N
  TOTAL:           N

Detected framework: <Next.js App Router | Astro | SvelteKit | plain HTML>
Detected styling:   <Tailwind | CSS modules | styled-components | none>

Open:
  ./growth/03-seo/pages/                ← all generated pages
  ./growth/03-seo/llms.txt              ← AI-search manifest
  ./growth/03-seo/sitemap.xml           ← search sitemap
  ./growth/03-seo/WIRE-UP.md            ← codebase integration plan

Next:
  /growth-wire      — apply WIRE-UP.md edits to the codebase interactively
```

5. **Unless `--no-wire` is passed to the parent orchestrator**, this command directly prompts:

> "SEO generation complete. Wire pages into the codebase now? (yes / preview / skip)"

If yes → invoke `/growth-wire`.
If preview → display `WIRE-UP.md` content.
If skip → exit.
