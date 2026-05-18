# Install guide

Four ways to install growth-engine, ordered by ease.

---

## 1. One-line install (Claude Code, recommended)

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/sofyanjamil/growth-engine/main/scripts/install.sh | bash
```

**Windows PowerShell:**
```powershell
iwr -useb https://raw.githubusercontent.com/sofyanjamil/growth-engine/main/scripts/install.ps1 | iex
```

What it does:
- Clones the repo into `~/.claude/plugins/growth-engine/`
- If a previous install exists at that path, runs `git pull` to update it (or, if non-git, backs it up before re-cloning)
- The `/growth*` commands appear in Claude Code automatically next session

**Update later:**
```bash
git -C ~/.claude/plugins/growth-engine pull
```

**Uninstall:**
```bash
rm -rf ~/.claude/plugins/growth-engine
```

---

## 2. Manual git clone (Claude Code)

If you'd rather skip the install script:

```bash
git clone https://github.com/sofyanjamil/growth-engine ~/.claude/plugins/growth-engine
```

Restart Claude Code. Run `/growth` in any project.

---

## 3. Vendor into your repo (Claude Code, version-locked)

Best for teams who want a stable, reviewed version of the plugin pinned to their project:

```bash
git clone https://github.com/sofyanjamil/growth-engine tools/growth-engine
git add tools/growth-engine
git commit -m "Vendor growth-engine v0.1.0"
```

To make Claude Code pick it up from the vendor location, either:

**a) Symlink** (macOS/Linux):
```bash
ln -s "$(pwd)/tools/growth-engine" ~/.claude/plugins/growth-engine
```

**a-alt) Junction** (Windows PowerShell, run as admin or with developer mode enabled):
```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\.claude\plugins\growth-engine" -Target "$PWD\tools\growth-engine"
```

**b) Copy** (simpler, but won't auto-sync with the vendored copy):
```bash
cp -r tools/growth-engine ~/.claude/plugins/growth-engine
```

**Update later** (vendored):
```bash
cd tools/growth-engine
git pull
```

---

## 4. Other AI coding agents

growth-engine's skills + references are pure markdown — any LLM-based agent can run the workflow by reading [`AGENT.md`](../AGENT.md).

```bash
git clone https://github.com/sofyanjamil/growth-engine
```

Then point your agent at `AGENT.md`. Per-agent guides:

- **Cursor** — [`using-with-cursor.md`](using-with-cursor.md)
- **Aider** — [`using-with-aider.md`](using-with-aider.md)
- **Codex / GitHub Copilot CLI / others** — [`using-with-codex.md`](using-with-codex.md)
- **Any agent (generic)** — [`using-with-any-agent.md`](using-with-any-agent.md)

---

## Verifying the install

Inside Claude Code, type `/` and look for these commands in the picker:
- `/growth`
- `/growth-market`
- `/growth-content`
- `/growth-seo`
- `/growth-wire`

If they don't show up:
1. Confirm the install path exists: `ls ~/.claude/plugins/growth-engine/`
2. Confirm `plugin.json` is at `~/.claude/plugins/growth-engine/.claude-plugin/plugin.json`
3. Restart Claude Code (sometimes plugins need a fresh session to be picked up)
4. Open an issue: https://github.com/sofyanjamil/growth-engine/issues

---

## What gets installed where

| Path | Purpose |
|---|---|
| `~/.claude/plugins/growth-engine/.claude-plugin/plugin.json` | Plugin manifest |
| `~/.claude/plugins/growth-engine/skills/` | 3 skills (market-validate, content-month, seo-engine) |
| `~/.claude/plugins/growth-engine/commands/` | 5 slash commands |
| `~/.claude/plugins/growth-engine/agents/` | 2 parallel writer agents (Sonnet) |
| `~/.claude/plugins/growth-engine/references/` | 22 reference docs (frameworks, patterns, schemas) |

The plugin **does not** write anywhere outside its own dir during install. When you run `/growth`, output goes to `./growth/` in the project where you invoked it — never to the plugin dir.
