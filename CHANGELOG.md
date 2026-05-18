# Changelog

All notable changes to growth-engine are documented in this file. Versioning follows [SemVer](https://semver.org/).

## [0.1.0] — 2026-05-18

Initial public release.

### Added

- **3 skills**: `market-validate`, `content-month`, `seo-engine`
- **5 commands**: `/growth`, `/growth-market`, `/growth-content`, `/growth-seo`, `/growth-wire`
- **2 parallel writer agents**: `content-week-writer` (Sonnet, 4 in parallel), `seo-page-writer` (Sonnet, 5 in parallel — one per SEO pillar)
- **22 reference docs**: 8 frameworks (Lean Startup, Business Model Canvas + Porter + SWOT, financial, competitive, metrics, data sources, AI landscape, funding), virality pattern library, image-prompt cookbook, SEO patterns, AI-SEO tactics, output schemas
- **Free-API-only**: `WebSearch` + `WebFetch` for competitor teardown, Google autosuggest, People-Also-Ask, Reddit/Quora mining
- **Multi-language support**: `--lang he,ar,en` (multi-lang per run)
- **Auto-detection**: scans `README`, `package.json`, `.planning/`, pricing files, locale files, hero copy, live URL
- **Idempotent wire-up**: `/growth-wire` detects framework (Next.js, Astro, SvelteKit, Vue, plain HTML) and applies markered edits safely re-runnable
- **`AGENT.md`**: self-contained prompt for non-Claude-Code agents (Cursor, Aider, Codex, etc.)
- **Install scripts**: `scripts/install.sh` (bash) + `scripts/install.ps1` (PowerShell)
- **Per-agent docs**: Cursor, Aider, Codex, generic LLM

### Design choices

- **Model split**: parent model (Opus-class) for strategy, Sonnet for writing fan-out. Rough cost: 3–5× cheaper than Opus-only.
- **60/30/10 content ratio**: trust / engagement / product, enforced post-generation with ± 5% tolerance.
- **Output structure**: every artifact has both `.md` (source of truth) and `.html` (styled preview, inherits codebase Tailwind tokens or falls back to editorial dark theme).
- **No paid services**: zero hard dependencies on Stripe, OpenAI, Anthropic API keys, SERP APIs, or social media APIs.

### Known limitations / out of scope (planned for later)

- **No MCP server adapter** — non-Claude-Code agents must use `AGENT.md` manually; tool-call parity requires `v0.2`
- **No CLI wrapper** — runs only inside an LLM session; deferred to `v0.4`
- **Not yet listed in Claude Code plugin marketplace** — manual install via git clone or curl-pipe install scripts
- **No CI** — no markdown frontmatter linter, no JSON schema validation; planned for post-v0.1
- **Image generation is brief-only** — produces `og_image_description` and `image_description` fields; user provides their own Gemini 2.5 / GPT Image 2.0 invocation
