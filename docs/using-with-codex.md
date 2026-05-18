# Using growth-engine with Codex / GitHub Copilot CLI

This guide covers OpenAI Codex (`codex` CLI), GitHub Copilot CLI (`gh copilot`), Cline, Continue.dev, and similar agents that operate over a project with file read/write + shell.

## Setup

```bash
git clone https://github.com/sofyanjamil/growth-engine
cd <your-project>
```

## Running the workflow

### Codex CLI

```bash
codex "Read ../growth-engine/AGENT.md and execute Phase 1 on this codebase. Use web search for competitor data. Write outputs to ./growth/01-research/."
```

After Phase 1 completes, run:

```bash
codex "Continue to Phase 2 per AGENT.md. Read ./growth/references/{icp,positioning,competitors}.md first."
```

### GitHub Copilot CLI

```bash
gh copilot suggest "execute the growth-engine workflow"
```

Then in the interactive session, paste:
```
Read ../growth-engine/AGENT.md in full and start at Phase 1. Stop after each phase and confirm with me before continuing.
```

### Cline (VS Code extension)

1. Open VS Code in your project
2. Open Cline's chat panel
3. Click "Attach files" → select `../growth-engine/AGENT.md`
4. Prompt: `Execute the full growth-engine workflow on this codebase. Default flags. Stop after each phase for review.`

Cline handles multi-step file edits well; this is one of the more reliable non-Claude-Code workflows.

### Continue.dev (VS Code / JetBrains)

In Continue's chat, use the `@file` reference to load `AGENT.md`:

```
@file:../growth-engine/AGENT.md

Execute Phase 1 on this codebase. Use web search for competitor research. Stop and show me the verdict.
```

## Tips

- **Pre-create directories**: every agent will trip on missing paths.
  ```bash
  mkdir -p growth/{01-research,references} growth/02-content/per-day growth/03-seo/pages/{blog,vs,alternatives,integrations,glossary}
  ```
- **Web search capability is the bottleneck.** If your agent can't search the web, it'll hallucinate competitor data. Either:
  - Use an agent that has web access (Cursor, Cline, Continue with web tools enabled)
  - Pre-feed the agent: paste competitor URLs, the user's own URL, and 2–3 search result pages before invoking
- **Strong model required.** GPT-4 / Claude Sonnet / GPT-5 / Claude Opus all work. GPT-3.5 / Claude Haiku will drift from the schemas.
- **Run one phase per session** if your context window is tight. After Phase 1, start a fresh session for Phase 2 — the sidecars in `./growth/references/` carry the state forward, you don't need to re-load AGENT.md's earlier sections.

## What you lose vs. native Claude Code

- No parallel writing (Phase 2 writes 180 pieces serially, Phase 3 writes 30 pages serially)
- No `/growth*` slash commands — invoke via prompts
- No idempotent wire-up markers — manual file edits in Phase 4
- Runtime is roughly 3–5× longer
- Cost can be higher (no cheap-model fan-out)

Output quality should match Claude Code.
