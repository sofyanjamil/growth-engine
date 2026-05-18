# Using growth-engine with Aider

Aider is a CLI-based pair-programming agent. It can run the growth-engine workflow but needs a slightly different invocation pattern than chat-based tools.

## Setup

```bash
git clone https://github.com/sofyanjamil/growth-engine
cd <your-project>
```

## Running the workflow

Start Aider in your project with `architect` mode (better for the strategy phases) and the growth-engine repo added to context:

```bash
aider --architect \
  --read ../growth-engine/AGENT.md \
  --read ../growth-engine/references/output-schemas.md \
  --read ../growth-engine/references/frameworks/validation-frameworks.md \
  --read ../growth-engine/references/frameworks/business-frameworks.md \
  --read ../growth-engine/references/frameworks/competitive-frameworks.md
```

Then prompt:

```
Execute Phase 1 of AGENT.md on this codebase.
Scan README.md, package.json, .planning/ for product signals.
Use web search for competitor data.
Write outputs to ./growth/01-research/.
Stop after Phase 1 and show me the verdict.
```

## Per-phase invocation (lower context cost)

Aider's context window is precious — load only what you need per phase:

### Phase 1 (market research)
```bash
aider --architect \
  --read ../growth-engine/AGENT.md \
  --read ../growth-engine/references/frameworks/*.md \
  --read ../growth-engine/references/output-schemas.md
```

### Phase 2 (IG campaign)
```bash
aider --architect \
  --read ../growth-engine/AGENT.md \
  --read ../growth-engine/references/virality.md \
  --read ../growth-engine/references/image-prompt-cookbook.md \
  --read ../growth-engine/references/output-schemas.md \
  --read ./growth/references/*.md
```

### Phase 3 (SEO)
```bash
aider --architect \
  --read ../growth-engine/AGENT.md \
  --read ../growth-engine/references/seo-patterns.md \
  --read ../growth-engine/references/ai-seo-tactics.md \
  --read ../growth-engine/references/output-schemas.md \
  --read ./growth/references/*.md
```

## Tips for Aider specifically

- **Use `--architect` mode** for strategy phases — gives you the reasoning before the file edits, so you can sanity-check before pages get written.
- **Use `--no-auto-commits`** during the writing phases — Aider's default is to commit after each file edit; for 180 IG pieces that's 180 commits. Squash at the end instead.
- **Pre-create the output dirs** to avoid path errors:
  ```bash
  mkdir -p growth/01-research growth/02-content/per-day growth/03-seo/pages/{blog,vs,alternatives,integrations,glossary} growth/references
  ```
- **Use a strong model** — `--model claude-sonnet-4-6` minimum for the writing phases. Smaller models drift from the schemas.
- **`/web` for live competitor data** — Aider's `/web <url>` command fetches and adds a URL's content to context. Use during competitor teardown.

## What you lose vs. native Claude Code

- No parallel fan-out — Phase 2 and Phase 3 run serially (Aider is single-threaded by design)
- No native slash commands — you invoke phases via prompts
- No `AskUserQuestion` UI — Q&A happens in the chat

Quality is identical; runtime is ~3–5× longer.
