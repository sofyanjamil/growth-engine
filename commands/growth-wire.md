---
description: Interactively wire generated SEO pages into the current codebase based on ./growth/03-seo/WIRE-UP.md. Shows each proposed edit, asks per-edit, supports skip/abort. Idempotent — already-applied edits are detected via marker comments and skipped.
argument-hint: "[--apply-all] [--dry-run]"
---

# /growth-wire — wire SEO into codebase

Apply the edits described in `./growth/03-seo/WIRE-UP.md` to the codebase. Interactive by default.

## Pre-flight

1. Verify `./growth/03-seo/WIRE-UP.md` exists. If not, abort with:
   > "No WIRE-UP plan found. Run `/growth-seo` first to generate SEO pages and the wire-up plan."
2. Read `WIRE-UP.md` and parse the list of proposed edits.
3. Detect framework signals from `package.json` and current file tree to verify the `WIRE-UP.md` plan is still appropriate (it may have been generated against a different framework version).

## Arguments

`$ARGUMENTS`

| Flag | Default | Meaning |
|---|---|---|
| `--apply-all` | off | Apply every edit without per-edit prompt (still skips already-applied via markers) |
| `--dry-run` | off | Print what WOULD be done without modifying anything |

## Flow

For each edit in `WIRE-UP.md`:

1. **Check idempotency marker**: scan the target file (if it exists) for `// @growth-engine:wire-up:<edit-id>` (or framework-appropriate comment syntax). If found, **skip with note**: "Already applied — skipping."
2. **Display diff**: show the edit (file path, action: create/modify/insert, content preview — first ~30 lines).
3. **Prompt** via `AskUserQuestion` (unless `--apply-all`):
   - **apply** — write the change.
   - **skip** — skip this edit, move on.
   - **abort** — stop processing further edits, preserve already-applied edits.
4. **On apply**:
   - If creating a file: use `Write`.
   - If modifying: use `Read` first (mandatory before `Edit`), then `Edit`.
   - Always include the idempotency marker comment in the inserted content.
5. **On dry-run**: print "[DRY-RUN] would <action> at <path>" and move on. Do NOT modify any file.

## Summary

After all edits processed (or aborted):

```
✓ Wire-up complete

Applied:        N
Skipped:        N (already applied or user-skipped)
Aborted:        <yes/no>
Edits remaining: N (if aborted)

Wired files:
  - src/app/blog/[slug]/page.tsx
  - content/blog/*.md
  - public/llms.txt
  - public/sitemap.xml
  - ...

Next steps:
  1. Run your dev server and verify pages render: <detected-dev-command>
  2. Submit sitemap to Google Search Console: <sitemap URL>
  3. Verify llms.txt is reachable: <site>/llms.txt
  4. Inspect schema.org markup via https://validator.schema.org/
```

## Safety rules

- **Never** overwrite a file without a pre-existing marker if the file has changes the user might lose. If the file exists and has no marker, prompt: "Target file exists without growth-engine marker. Append / replace / skip?"
- **Always** Read before Edit (required by harness).
- **Never** modify files outside the codebase root. WIRE-UP.md paths are validated to be relative paths that don't escape via `..` or absolute paths.
- **Never** modify `.git/`, `node_modules/`, `.next/`, `dist/`, `build/`, or any path the user has gitignored at top level — refuse and warn.
- **Never** run `npm install` or other shell side effects as part of wire-up. If `WIRE-UP.md` recommends dependency installs, list them in the final summary as "next steps for the user" but do not execute.

## On error

If an `Edit` fails (e.g. `old_string` not unique, target file changed since WIRE-UP.md generation):
- Skip that edit.
- Log to `./growth/03-seo/WIRE-UP-LOG.md` for the user to resolve manually.
- Continue with remaining edits unless user aborts.
