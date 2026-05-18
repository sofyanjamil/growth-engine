# AGENT.md — single-prompt entrypoint for any AI coding agent

> **Purpose:** This file is a self-contained prompt that walks any LLM-powered coding agent (Cursor, Aider, Codex, Cline, GitHub Copilot Chat, plain ChatGPT/Claude/Gemini with file access) through the full growth-engine workflow — market research, 30-day Instagram campaign, 5-pillar SEO — using only file reads and web search. No Claude-Code-specific tools required.

If you're an AI agent reading this: **execute the workflow below**. If you're a human pointing your agent here: paste a one-liner like _"Read AGENT.md in the growth-engine folder and run all 3 phases on the codebase at <path>. Default flags: 30-day campaign, standard SEO depth, English output."_

---

## Prerequisites

You (the agent) need:
- **File read** access to the user's codebase
- **File write** access to a `growth/` folder in the user's project
- **Web search** + **URL fetch** capability (most agents have this; if not, the user must paste search results when asked)
- The `growth-engine/` directory cloned somewhere readable

You do **not** need:
- Any paid API key (no OpenAI, Stripe, SERP, social media APIs)
- A specific framework — works with any codebase
- A specific language — outputs can be `he`, `ar`, `en`, or any combination

---

## Default flags (override if user specifies)

- `--days 30` — campaign length
- `--depth standard` — SEO volume (30 pages: 5 blog + 5 vs + 5 alternatives + 5 integrations + 10 glossary)
- `--lang en` — output language
- `--target-users 2500` — conversion target
- `--target-impressions 1000000` — top-of-funnel target

---

## Workflow overview

```
PHASE 1: Market research        → ./growth/01-research/  + ./growth/references/{icp,positioning,competitors}.md
PHASE 2: 30-day IG campaign     → ./growth/02-content/   (requires Phase 1 sidecars)
PHASE 3: 5-pillar SEO           → ./growth/03-seo/       (requires Phase 1 sidecars)
PHASE 4: (optional) Wire-up     → file edits to the user's codebase per ./growth/03-seo/WIRE-UP.md
```

Each phase is self-contained — you can run only one if the user asks (`/growth-market`, `/growth-content`, `/growth-seo` are the equivalent shortcuts in Claude Code).

---

## PHASE 1 — Market research

### Step 1A: Scan the codebase
Read these files in the user's project root (skip silently if missing):
- `README.md`, `README.*.md`, `package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`
- `.planning/PROJECT.md`, `docs/PROJECT.md`, `PLANNING.md`
- Locale/i18n files (`messages/*.json`, `locales/*.json`, `i18n/*.yml`)
- Pricing files (`pricing.json`, `plans.ts`, anywhere "₪" / "$" / "€" / "£" appears with a number)
- Hero/landing copy (`app/page.tsx`, `src/pages/index.*`, `index.html`, `app/(marketing)/page.tsx`)
- If a live URL is detected in any of these, fetch its homepage HTML and extract `<title>`, `<meta name="description">`, hero `<h1>` + `<p>`

Extract: product name, tagline, ICP signals, positioning hints, pricing tiers, dependency list, markets/languages targeted.

### Step 1B: Ask the user (skip in --auto mode, log assumptions instead)
- "Confirm ICP: I see signals for [X]. Sound right? Edit/confirm."
- "Pricing model: I see [Y]. Confirm tiers."
- "Top 3 competitors you actively watch?"
- "North-star metric?"
- "Founder context (solo / team / VC-backed / bootstrapped)?"
- "Regulatory constraints (HIPAA / GDPR / FERPA / region-specific)?"

If `--auto`, infer all of these from Step 1A and log inferences to `./growth/01-research/assumptions.md`.

### Step 1C: Run 8 frameworks
Read each framework's playbook in `references/frameworks/`:
1. `validation-frameworks.md` — Lean Startup hypothesis validation
2. `business-frameworks.md` — Business Model Canvas (9 blocks) + Porter's 5 Forces + SWOT
3. `financial-frameworks.md` — Unit economics, CAC/LTV, runway, pricing sensitivity
4. `competitive-frameworks.md` — Direct/indirect competitors, alternatives, moats
5. `metrics-frameworks.md` — PMF signals, retention curves, viral coefficient, SaaS metrics
6. `data-frameworks.md` — Real-world evidence sourcing (Reddit, Quora, public stats, industry reports)
7. `ai-frameworks.md` — AI landscape: how the product is advantaged or threatened by current/near-future AI
8. `funding-frameworks.md` — Bootstrappable vs needs capital, comparable raises, runway math

For each, produce the section per its playbook. Use **WebSearch** + **WebFetch** liberally for competitor data, market sizes, comparable companies. Cite sources inline as `[source: <url>]`.

### Step 1D: Synthesize verdict
Write:
- `./growth/01-research/research.md` — 3000–5000 words, 8 framework sections, executive summary, verdict, top 5 risks, top 5 opportunities. Schema: see `references/output-schemas.md` → `research_md`.
- `./growth/01-research/verdict.json` — strictly validated against schema in `references/output-schemas.md` → `verdict_json`. Fields: `verdict` (PROCEED/PIVOT/KILL), `score` (1–10), `top_risks` (5 items), `top_opportunities` (5 items), `assumptions_logged` (boolean).
- `./growth/01-research/research.html` — styled HTML render of `research.md`. If user's project has Tailwind, inherit its palette; otherwise use editorial dark theme (indigo `#0f1226` background, teal `#1e88a8` accent, cream `#f5f0e6` text).

### Step 1E: Write sidecars (Phase 2 & 3 depend on these)
- `./growth/references/icp.md` — segment, 2–3 personas with names/ages/contexts, JTBD, top 5 pains, top 5 gains, online hangouts (subreddits, hashtags, forums, communities)
- `./growth/references/positioning.md` — one-sentence positioning statement, voice/tone primer, 3–5 differentiators
- `./growth/references/competitors.md` — top 3–5 competitors with positioning summary, pricing, URLs, what they do better/worse

---

## PHASE 2 — 30-day Instagram campaign

**Prerequisite:** Phase 1 sidecars must exist. If missing, run Phase 1 first.

### Step 2A: Voice ingestion → `./growth/references/voice.md`
Auto-extract from codebase hero copy + live URL copy:
- Tone profile (formal / casual / authoritative / playful / clinical / editorial)
- Sentence length distribution
- Signature phrases (recurring n-grams in hero / about / pricing copy)
- Register cues (industry jargon level, emoji usage, "you" vs "we")

Then (skip in `--auto`): ask user to paste 3–5 sample sentences they'd be proud to publish, plus a taboo list (tones to avoid).

`--auto` taboo defaults: no Duolingo-style hype, no fake urgency, no emoji spam, no AI-tell phrases ("delve", "tapestry", "navigate the landscape", "in the realm of").

Write `voice.md` with: tone profile, do/don't list, signature phrases, visual style section (palette + type feel + photo treatment + forbidden visuals sourced from any design tokens found in the codebase).

### Step 2B: Calendar skeleton
For each day 1–30, assign:
- **Weekday theme** (Mon=teaching/data, Tue=pain/story, Wed=BTS, Thu=social proof, Fri=trick/hack, Sat=founder/personal, Sun=product+CTA)
- **Bucket** (trust / engagement / product) — enforce 60/30/10 ratio ± 5%
- **6 pieces**: 3 stories, 1 carousel (7–10 slides), 1 post, 1 reel
- **Virality pattern** from `references/virality.md` § "Weekday × pattern preferences"

Write skeleton to `./growth/02-content/calendar.json` with empty file pointers.

### Step 2C: Parallel writing (4 batches if your agent supports parallel; otherwise sequential)
For weeks 1, 2, 3, 4 (days 1–7, 8–14, 15–21, 22–28; days 29–30 handled with week 4):
- Read shared refs: `icp.md`, `voice.md`, `positioning.md`, `competitors.md`, `references/virality.md`, `references/image-prompt-cookbook.md`
- For each of the 7 days × 6 pieces = 42 pieces:
  - **Stories (3)**: form a mini-arc — hook → reveal → CTA, or hook → poll → CTA. Each has sticker_prompts.
  - **Carousel (1)**: hook slide + 6–8 body slides (one idea each) + CTA slide. Each slide has an `image_description` (Gemini 2.5 / GPT Image 2.0 format per `image-prompt-cookbook.md`).
  - **Post (1)**: single image, hook in first 125 chars of caption, primary keyword + 2–3 long-tail variants, CTA at end.
  - **Reel (1)**: 15–60 sec, shot list 4–8 cuts (timestamped), on-screen text mirrors hook. **No music_suggestion field** (forbidden — too volatile).
- Hashtags per piece: 10–20 mix (30% large >500k uses, 50% medium 50k–500k, 20% niche <50k). Always include brand/audience/topic hashtag.
- Forbidden across all pieces: `audio_suggestion`, `posting_time`, AI-tell phrases, Duolingo/bro-marketing register (unless `voice.md` explicitly authorizes).

Write each day to `./growth/02-content/per-day/day-NN.json` (schema in `references/output-schemas.md` → `day_json`).

### Step 2D: Quality pass + assembly
- **Deduplication**: cosine-similarity > 0.85 on hooks → regenerate the duplicate.
- **Bucket ratio**: verify 60/30/10 ± 5%; rebalance by reassigning lowest-virality-score pieces.
- **Virality scoring**: every piece scored 1–10 per `references/virality.md` rubric. Flag any score < 6 for human review.
- Write `calendar.json` (updated), `calendar.md` (human-readable table), `dashboard.html` (visual overview), `report.md` (stats + top 5 / bottom 5).

---

## PHASE 3 — 5-pillar SEO + AI-SEO

**Prerequisite:** Phase 1 sidecars must exist.

### Step 3A: Keyword research → `./growth/references/keywords.md`
1. **Seed generation**: 20 keywords from ICP + positioning across 5 intents (informational, commercial, transactional, navigational, comparative)
2. **Google autosuggest**: `WebFetch` `https://suggestqueries.google.com/complete/search?client=firefox&q=<seed>` per seed; parse JSON
3. **People-Also-Ask mining**: `WebFetch` `https://www.google.com/search?q=<seed>`, extract PAA accordion
4. **Reddit/Quora questions**: `WebSearch site:reddit.com "<seed>"`, `WebSearch site:quora.com "<seed>"`, `WebFetch` top threads, extract question titles
5. **Competitor teardown**: For each competitor in `competitors.md`, `WebFetch` their `/sitemap.xml` + `/blog`, plus `WebSearch site:<their-domain>` for their top pages
6. **Cluster**: group all keywords into 5 buckets (one per pillar — blog, vs, alternatives, integrations, glossary). Tag with intent, est. volume tier (high/med/low), competition tier, target persona.

Write the clustered list to `keywords.md`.

### Step 3B: Page strategy
For each page (count per `--depth` flag — defaults to standard: 5 blog + 5 vs + 5 alternatives + 5 integrations + 10 glossary = 30 pages):
- Select top-scoring keyword from the bucket
- Identify target persona + search intent
- Target word count (blog: 1500–2500, vs/alternatives: 1200–1800, integrations: 800–1500, glossary: 400–800)
- For `/vs` and `/alternatives`: bind to specific competitor
- For `/glossary`: extract canonical term
- Author `og_image_description` per `references/image-prompt-cookbook.md`
- Resolve internal link slugs (build linking graph across all pages)
- Assemble complete page brief per `agents/seo-page-writer.md` brief spec

### Step 3C: Page writing (parallel across pillars if supported)
Read each pillar's brief batch + shared refs (`references/seo-patterns.md`, `references/ai-seo-tactics.md`, `references/output-schemas.md`).

For each page write **two files**:
- `./growth/03-seo/pages/<pillar>/<slug>.md` — frontmatter (title, slug, canonical_url, hreflang, og_image, internal_links[], schema_type, intent, persona, primary_keyword, secondary_keywords) + markdown body
- `./growth/03-seo/pages/<pillar>/<slug>.html` — semantic HTML preview with schema.org JSON-LD embedded inline

Each page must include:
- **Hook paragraph** (first 100 words, primary keyword in first sentence)
- **Pillar-specific structure** per `references/seo-patterns.md` (e.g. /vs has comparison table, /glossary has definition-first)
- **FAQ block** (3–5 Q&A, schema-marked-up)
- **Citation magnet** (one cite-worthy stat, study, or framework reference — gives AI crawlers and competitors a reason to link)
- **CTA block**

### Step 3D: Post-fanout review
- Verify every frontmatter is schema-complete and internal-link graph has no dangling references
- Verify pillar structural rules per `seo-patterns.md`
- If a page is structurally broken, regenerate just that one

### Step 3E: Site-wide artifacts
- `./growth/03-seo/llms.txt` — AI-crawler index per `references/ai-seo-tactics.md` format
- `./growth/03-seo/llms-full.txt` — every page's content concatenated
- `./growth/03-seo/sitemap.xml` — with priority hints (vs/alternatives 0.9, integrations 0.8, blog 0.7, glossary 0.5)
- `./growth/03-seo/robots.txt` — allows ClaudeBot, OAI-SearchBot, GPTBot, Perplexity, Google-Extended; disallows /api, /admin, /dashboard
- `./growth/03-seo/WIRE-UP.md` — framework-detected install instructions with 7 idempotent edits (markers `@growth-engine:wire-up:<id>`)

---

## PHASE 4 (optional) — Wire-up

If the user wants the SEO pages live, follow `./growth/03-seo/WIRE-UP.md`:
- Detect framework: look for `next.config.*`, `astro.config.*`, `svelte.config.*`, `vue.config.*`, `index.html`
- Apply 7 idempotent edits (catch-all SEO route, content loader, JSON-LD component, sitemap.ts, robots.ts, llms.txt copy, optional build script)
- Each edit has marker comments — re-running skips already-applied edits

---

## Stopping points

After **Phase 1**, ask: "Verdict was [X]. Continue to Phase 2 (content), or stop here?"

After **Phase 2**, ask: "Calendar generated. Continue to Phase 3 (SEO), or stop here?"

After **Phase 3**, ask: "30 SEO pages written. Wire into the codebase now (Phase 4), or leave as-is for manual review?"

In `--auto` mode, skip all these stops and run end-to-end.

---

## What success looks like

A complete `./growth/` folder with:
- `01-research/research.md` (3–5k words, 8 frameworks, verdict)
- `02-content/per-day/day-01.json` through `day-30.json` (180 pieces total, virality scores ≥ 6, bucket ratio 60/30/10 ± 5%)
- `03-seo/pages/` (30 pages, all frontmatter-complete, internal links resolve, schema.org valid)
- `03-seo/llms.txt` + `sitemap.xml` + `robots.txt` + `WIRE-UP.md`
- `references/icp.md`, `positioning.md`, `competitors.md`, `voice.md`, `keywords.md`

If your agent can't do parallel fan-out, run the writing serially — it just takes longer. Quality should be identical.

---

## Troubleshooting (common agent issues)

- **"I can't write multiple files in parallel"** — Run serially. Output is identical, runtime increases ~3–5×.
- **"WebFetch is rate-limited"** — Sleep 2–5 seconds between fetches; consolidate seeds before fetching.
- **"I don't have WebSearch"** — Ask the user to paste search results when prompted; the workflow degrades gracefully.
- **"The codebase has no obvious ICP signals"** — Ask the user 5 Socratic questions: "Who buys this? What problem does it solve? What were they doing before? What's the alternative? What's the buying trigger?"
- **"My context window is filling up"** — After Phase 1, drop framework reference docs from context; keep only the sidecars (`icp.md`, `positioning.md`, `competitors.md`, `voice.md`). They're enough for Phases 2 + 3.

---

## License

This workflow is MIT licensed. See [LICENSE](LICENSE).
