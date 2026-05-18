# Using growth-engine with Cursor

Cursor doesn't have native Claude-Code-plugin support, but it can execute the entire growth-engine workflow by reading [`AGENT.md`](../AGENT.md).

## Setup

```bash
git clone https://github.com/sofyanjamil/growth-engine
cd <your-project>
ln -s ../growth-engine .growth-engine    # or copy, or symlink wherever convenient
```

(On Windows use a junction: `New-Item -ItemType Junction -Path .growth-engine -Target ..\growth-engine`)

## Running the workflow

Open Cursor in your project. Open the chat panel (`Cmd/Ctrl+L`) and paste:

```
Read .growth-engine/AGENT.md and execute Phase 1 (market research) on this codebase.
Default flags: en output, standard depth. Stop after Phase 1 and show me the verdict before continuing.
```

Cursor will:
1. Read `AGENT.md`
2. Read your codebase per the Phase 1 scan instructions
3. Run the 8 frameworks (using its built-in web search for competitor data)
4. Write `./growth/01-research/` files
5. Stop and show you the verdict

To continue: paste `Continue to Phase 2` or `Continue to Phase 3`.

## Tips for Cursor specifically

- **Use Composer mode** for the writing phases — Phase 2 (180 IG pieces) and Phase 3 (30 SEO pages) each touch many files. Composer handles multi-file generation better than the inline chat.
- **Cap the model** — set Cursor to Claude Sonnet 4.6+ or GPT-4.1+ in Cursor Settings → Model. The frameworks involve reasoning over 3–5k word documents.
- **Disable auto-context** for the writing phases — `AGENT.md` is self-contained. Pulling extra repo context just bloats the prompt.
- **`@AGENT.md`** at the start of every message — Cursor's context window resets between turns, so re-referencing the file keeps it loaded.

## What you lose vs. native Claude Code

| Feature | Claude Code | Cursor (via AGENT.md) |
|---|---|---|
| Parallel writing (4-8× speedup) | Yes (`Agent` tool spawns Sonnet subagents) | No — serial only |
| Slash commands | `/growth`, `/growth-market`, etc. | Manual prompt |
| Auto-Q&A flow | Native `AskUserQuestion` UI | Chat-based, slightly clunkier |
| Idempotent wire-up markers | `Edit` tool with marker checks | Manual file edits |
| Cost per run | ~$8–15 (mixed Opus + Sonnet) | ~$15–40 (no parallel cost split) |

Quality of output should be identical — the references and schemas are the same.

## Known issues

- Cursor occasionally truncates very long file writes (>2k lines). If `research.html` or `dashboard.html` come out incomplete, ask: "Re-write `growth/01-research/research.html` in full, no truncation."
- Cursor's web search is sometimes flakier than `WebFetch`. If competitor data is thin, ask: "Re-run the competitor teardown for [competitor]: fetch their homepage, pricing, and most-recent blog post."
