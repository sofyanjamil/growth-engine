# Using growth-engine with any LLM-based agent

If your agent isn't covered by the dedicated guides ([Cursor](using-with-cursor.md), [Aider](using-with-aider.md), [Codex/Copilot/Cline](using-with-codex.md)), this generic guide applies.

## Minimum agent requirements

Your agent needs:

1. **File read** — to read `AGENT.md` and the user's codebase
2. **File write** — to write outputs into `./growth/`
3. **Web access** (search + fetch) — for competitor teardown, keyword research, Google autosuggest, Reddit/Quora mining
4. **A strong model** — Claude Sonnet 4.6+, GPT-4.1+, Gemini 2.5 Pro+, or equivalent. Smaller models drift from schemas.

If your agent is missing web access, you (the human) will need to paste search results when prompted. The workflow degrades gracefully.

## The minimum prompt

```
You are about to execute the growth-engine workflow on this codebase.

Step 1: Read the full contents of `<path>/AGENT.md`.
Step 2: Execute the phases described in that file, in order.
Step 3: After each phase, stop and ask me to confirm before continuing.

Default flags: --days 30 --depth standard --lang en.

Write all outputs to ./growth/ in this project.
```

Replace `<path>` with wherever you cloned growth-engine.

## Bare-minimum invocation (one-shot, --auto mode)

```
Read <path>/AGENT.md and run all 3 phases end-to-end on this codebase.
Use --auto: skip all Q&A, infer everything, log assumptions to ./growth/01-research/assumptions.md.
Default flags otherwise.
```

## Plain-LLM invocation (no agent harness at all)

You can even run this workflow in a plain Claude.ai, ChatGPT, or Gemini chat — just one phase per session. Example:

**Session 1 (Phase 1):**
> _Upload `AGENT.md`, your README.md, package.json, and any pricing/landing copy files._
> _Prompt:_ "Read AGENT.md. Execute Phase 1 only (market research). Use web search liberally for competitor data. At the end, give me three files I can save: research.md, verdict.json, and (separately) icp.md + positioning.md + competitors.md."

**Session 2 (Phase 2):**
> _Upload `AGENT.md`, plus the icp/positioning/competitors files from session 1._
> _Prompt:_ "Read AGENT.md. Execute Phase 2 only. Default flags. Output 30 day-NN.json files I can save."

**Session 3 (Phase 3):**
> _Same pattern with the SEO references + frameworks for SEO patterns._

This is tedious but works.

## Troubleshooting

### "The agent is hallucinating competitor data"
Your agent doesn't have web access or it's being lazy. Either:
- Switch to an agent with web tools (Perplexity, Cursor with web enabled, Claude Code with WebFetch)
- Manually paste competitor URLs + Google search result pages into the chat before each competitor analysis

### "Output doesn't match the schema in output-schemas.md"
The model is drifting. Force schema compliance:
- After it writes a file, paste the file back and ask: "Validate this against the schema in `references/output-schemas.md` → `<schema_name>`. Fix any missing or wrong fields."
- Use a stronger model (Sonnet 4.6+, GPT-4.1+, Gemini 2.5 Pro+)

### "Context window keeps filling up"
- Don't load frameworks for phases that don't need them (Phase 2 doesn't need `business-frameworks.md`)
- Drop earlier-phase content from context — Phase 2/3 only need the sidecar files (`icp.md`, `positioning.md`, `competitors.md`, `voice.md`), not Phase 1's full research document

### "It's slower than the Claude Code version"
Yes — Claude Code parallelizes the writing across 4 (content) and 5 (SEO) Sonnet subagents. Other agents run serially. Runtime is typically 3–5× longer. Quality is the same.

### "I want parallel writing on a non-CC agent"
Not currently supported without an MCP server. Planned for growth-engine v0.2.

## Want native support for your agent?

Open an issue at https://github.com/sofyanjamil/growth-engine/issues with:
- Which agent
- What setup workflow felt clunky
- What an ideal one-command UX would look like

Or contribute a `docs/using-with-<agent>.md` PR.
