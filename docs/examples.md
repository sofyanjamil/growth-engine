# Examples — what a full `/growth` run produces

> This guide describes the **shape** of growth-engine's output. It doesn't ship sample artifacts in the repo (run the engine on your own codebase to see real output specific to your product).

## File-tree of a `--depth standard` run

```
./growth/
├── 01-research/
│   ├── research.md         ~4,000 words: 8-framework analysis, executive summary, verdict
│   ├── research.html       ~12 KB styled report (inherits codebase Tailwind palette or falls back to editorial dark theme)
│   └── verdict.json        ~1 KB schema-validated: PROCEED/PIVOT/KILL + score + top_risks[] + top_opportunities[]
│
├── 02-content/
│   ├── calendar.json       ~85 KB: 30 days × 6 pieces = 180 IG pieces with all metadata
│   ├── calendar.md         ~25 KB: human-readable schedule table
│   ├── dashboard.html      ~45 KB: visual overview (30 day-cards, color-coded by bucket, expandable)
│   ├── report.md           ~5 KB: bucket-ratio stats, virality distribution, top/bottom 5 pieces with flags
│   └── per-day/
│       └── day-01.json … day-30.json   (~5 KB each, 30 files)
│
├── 03-seo/
│   ├── pages/
│   │   ├── blog/           5 × {.md + .html}        ~8–15 KB each, ~2,000 word long-form articles
│   │   ├── vs/             5 × {.md + .html}        ~6–10 KB each, head-to-head comparisons
│   │   ├── alternatives/   5 × {.md + .html}        ~6–10 KB each, "alternatives to X" pages
│   │   ├── integrations/   5 × {.md + .html}        ~5–8 KB each
│   │   └── glossary/       10 × {.md + .html}       ~2–4 KB each, term definitions
│   ├── llms.txt            ~5 KB: AI-crawler index (ChatGPT, Perplexity, Claude)
│   ├── llms-full.txt       ~250 KB: full page corpus for AI ingestion
│   ├── sitemap.xml         ~6 KB: priority-tagged
│   ├── robots.txt          ~1 KB: allows ClaudeBot/OAI/Perplexity/Google-Extended, disallows /api /admin /dashboard
│   └── WIRE-UP.md          ~12 KB: framework-specific install instructions (Next.js / Astro / SvelteKit / Vue / HTML)
│
└── references/
    ├── icp.md              ~3 KB: segment, 2–3 personas with names/ages/contexts, JTBD, pains, gains, hangouts
    ├── positioning.md      ~1.5 KB: one-sentence positioning, voice/tone primer, 3–5 differentiators
    ├── competitors.md      ~5 KB: top 3–5 competitors with pricing, positioning, URLs
    ├── voice.md            ~3 KB: tone profile, do/don't list, signature phrases, visual style
    └── keywords.md         ~8 KB: keyword research output, clustered by pillar
```

Total: **~700–800 KB of structured, publish-ready content** per run.

## What each artifact contains

### `research.md` — Phase 1 deliverable

8 framework sections, each ~400–600 words:
1. **Lean Startup hypothesis validation** — hypothesis ladder, Sean Ellis PMF test status, Validation Board scoring
2. **Business model** — Business Model Canvas (9 blocks) + Porter's 5 Forces + SWOT
3. **Financial analysis** — pricing sanity, unit economics, CAC/LTV scenarios, runway, sensitivity tables
4. **Competitive analysis** — direct/indirect competitors, alternatives, moats, positioning map
5. **Metrics & PMF** — retention curve targets, virality coefficient, SaaS metrics, leading indicators
6. **Data sources** — Reddit/Quora/public stats/industry reports backing the thesis
7. **AI landscape** — how the product is advantaged or threatened by current/near-future AI
8. **Funding strategy** — bootstrappable vs needs capital, comparable raises, runway math

Closes with: executive summary, verdict (PROCEED / PIVOT / KILL), 1–10 viability score, top 5 risks, top 5 opportunities, recommended conditions.

### `day-NN.json` — Phase 2 daily output

Each day file has:
- `day`, `weekday`, `theme`, `bucket` (trust/engagement/product)
- `stories[]` (3) — each with: id, pattern, secondary_tags, virality_score, default_lang, localizations (he/ar/en), hook, caption, hashtags, CTA, image_description, image_prompts (`nano_banana` for Gemini 2.5, `gpt_image_2` for GPT Image 2.0), sticker_prompt
- `carousel` — 7–10 slides, each with slide_number, headline, body, image_description, image_prompts. Cover + body + CTA structure.
- `post` — single image, hook, caption, hashtags, CTA, image_prompts
- `reel` — hook, caption, hashtags, CTA, video_prompt, on_screen_text[], shot_list[] (timestamped 4–8 cuts), duration_seconds

### Each SEO page — Phase 3 deliverable

`<slug>.md` frontmatter:
- `pillar`, `slug`, `title`, `meta_description`, `canonical_url`
- `primary_keyword`, `secondary_keywords[]`, `search_intent`, `target_persona`, `estimated_search_volume`
- `date_published`, `date_modified`
- `og_image`, `og_image_alt`
- `schema[]` — Article + FAQPage + BreadcrumbList (and Product/SoftwareApplication for /vs pages)
- `internal_links[]` — resolved slugs from the global linking graph

`<slug>.md` body:
- Hook paragraph (first 100 words, primary keyword in first sentence)
- Pillar-specific structure (e.g., /vs pages have a comparison table with a "winner" column; /glossary pages are definition-first)
- FAQ block (3–5 Q&A, schema-marked-up)
- Citation magnet (one cite-worthy stat, study, or framework reference per page)
- CTA block

`<slug>.html`: semantic HTML preview with schema.org JSON-LD embedded inline, designed to inherit the codebase's Tailwind palette or fall back to the editorial dark theme.

### `WIRE-UP.md` — Phase 3 wiring deliverable

Auto-detects your framework. For Next.js (most common), emits 7 idempotent edits with `// @growth-engine:wire-up:<id>` markers:
1. **Catch-all SEO route** — e.g. `app/[locale]/(public)/[pillar]/[slug]/page.tsx`
2. **SEO content loader lib** — reads markdown from disk, parses frontmatter, returns structured data
3. **JSON-LD component** — safe schema.org injection, no raw HTML injection of user content
4. **`sitemap.ts`** — Next.js 16 canonical route
5. **`robots.ts`** — Next.js 16 canonical route
6. **Copy `llms.txt` and `llms-full.txt`** to `public/`
7. **Optional metadata signal** in `layout.tsx`

Re-running `/growth-wire` is idempotent — markers prevent duplicate edits.

## Validating output quality

After a run, check:

- [ ] `verdict.json` exists and validates against the schema in `references/output-schemas.md`
- [ ] `calendar.json` has 30 day-NN entries, each with 6 pieces
- [ ] Bucket ratio in `report.md` is 60/30/10 ± 5%
- [ ] No piece has `virality_score < 6` (would be flagged)
- [ ] Every SEO page has frontmatter, schema, FAQ block, citation magnet, internal links
- [ ] `internal_links[]` in every page references real slugs (no danglers)
- [ ] `sitemap.xml` lists every page; `llms.txt` lists ~30 top pages

If any of these are off, re-run just the relevant phase (`/growth-content` or `/growth-seo`) — phases are independent given the references sidecars.
