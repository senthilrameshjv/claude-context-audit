# Efficient Usage of Context in Claude Code, OpenCode, and Codex

This repository includes parallel context-management workflows for Claude Code plus AGENTS-based workflows that work in both OpenCode and Codex. They exist to keep each assistant pointed at the right files before it starts making decisions, especially in repos where large files, logs, workflows, and prompt assets can drift out of sync with the project's memory files.

The systems are conceptually the same:

- Claude Code uses `CLAUDE.md`, `.claude/skills/`, and `.claude/sentinel/`
- OpenCode and Codex use `AGENTS.md`, `.agents/skills/`, and `.agents/sentinel/`
- OpenCode also exposes project-local slash commands from `.opencode/commands/`

The goal is simple: reduce stale context, surface undocumented heavy files, catch dead references, and make debugging safer.

## Why these skills exist

Claude Code, OpenCode, and Codex can become less effective if the repo's "important files" are not documented in the assistant-facing project memory file.

In this repo:

- `CLAUDE.md` is the context anchor for Claude Code
- `AGENTS.md` is the context anchor for OpenCode and Codex

The skills help answer three questions:

1. Are the biggest files in the repo actually documented?
2. Does the context map reference files that no longer exist?
3. When debugging an error, is the failing area already documented or is the assistant operating with stale context?

## The three skills

All three assistants have the same three skills, with the same operational purpose.

### `audit`

Purpose:
- Runs a lightweight size audit
- Finds the top 5 largest files in the repo
- Flags files missing from the assistant's memory file as context debt

Claude version:
- Checks whether large files are documented in `CLAUDE.md`
- Lives in `.claude/skills/audit/`

OpenCode and Codex version:
- Checks whether large files are documented in `AGENTS.md`
- Lives in `.agents/skills/audit/`

Use `audit` when:
- You want a fast check before starting work
- You added new major files and want to know if the context map is behind
- You do not need the full sentinel scan

### `sentinel`

Purpose:
- Runs the full repository health scan
- Detects context debt
- Detects dead links in the memory file
- Produces a repository health score

Claude version:
- Scans `CLAUDE.md`
- Uses `.claude/sentinel/scanner.sh` or `.claude/sentinel/scanner.ps1`

OpenCode and Codex version:
- Scans `AGENTS.md`
- Uses `.agents/sentinel/scanner.sh` or `.agents/sentinel/scanner.ps1`

Use `sentinel` when:
- You are starting work in a repo and want the best overview first
- You suspect the context map is stale
- You want a stronger signal than `audit`
- You want exact entries to add to `CLAUDE.md` or `AGENTS.md`

### `watch`

Purpose:
- Reads recent log output, typically from `combined.log`
- Finds errors such as `ERROR`, `CRITICAL`, stack traces, or `500`
- Cross-checks the failing file against the sentinel scan
- Warns when the error is happening in an undocumented area

Claude version:
- Checks the failing area against `CLAUDE.md` coverage
- Lives in `.claude/skills/watch/`

OpenCode and Codex version:
- Checks the failing area against `AGENTS.md` coverage
- Lives in `.agents/skills/watch/`

Use `watch` when:
- You are debugging a failure from logs
- You want the assistant to verify context quality before proposing a fix
- You want to avoid patching a poorly documented part of the repo blindly

## How to invoke them

The repo contains Claude skill definitions plus AGENTS-based definitions that can be used from both OpenCode and Codex, but they are triggered differently.

### In Claude Code

The `.claude/skills/` versions are written as slash-style skills:

- `/audit`
- `/sentinel`
- `/watch`

These operate against `CLAUDE.md`.

### In OpenCode

The repo-local `.agents/skills/` definitions are OpenCode-compatible skills, and the project-local `.opencode/commands/` files provide slash-command wrappers:

- `/audit`
- `/sentinel`
- `/watch [logfile]`

These operate against `AGENTS.md`.

OpenCode can also load the same skills directly from `.agents/skills/` when a plain-language request matches their descriptions.

### In Codex

The `.agents/skills/` versions are repo-local Codex skills:

- `$audit`
- `$sentinel`
- `$watch`

These operate against `AGENTS.md`.

In Codex, plain-language requests can also trigger the same behavior if the request clearly matches the skill's purpose.

## Recommended usage at project start

When starting a project or joining a repo for the first time, use the skills in this order.

### For Claude Code

1. Run `/sentinel`
2. Fix any dead links or undocumented heavy files in `CLAUDE.md`
3. If you only want a quick follow-up check later, use `/audit`

### For OpenCode

1. Run `/sentinel`
2. Fix any dead links or undocumented heavy files in `AGENTS.md`
3. If you only want a quick follow-up check later, use `/audit`

### For Codex

1. Run `$sentinel`
2. Fix any dead links or undocumented heavy files in `AGENTS.md`
3. If you only want a quick follow-up check later, use `$audit`

This gives the assistant a cleaner context boundary before implementation starts.

## Recommended usage during active development

Use the skills based on what kind of work you are doing.

### When adding new systems or large files

Use:
- `/audit` in Claude Code
- `/audit` in OpenCode
- `$audit` in Codex

Reason:
- It is the fastest way to catch new context debt before it accumulates

### When the repo feels confusing or stale

Use:
- `/sentinel` in Claude Code
- `/sentinel` in OpenCode
- `$sentinel` in Codex

Reason:
- It checks both missing documentation and dead links
- It gives a single health score for the repo's assistant-facing context

### When debugging from logs

Use:
- `/watch` in Claude Code
- `/watch` in OpenCode
- `$watch` in Codex

Reason:
- It ties the runtime failure back to context coverage
- It helps distinguish "real bug in documented area" from "bug in an area the assistant may not fully understand yet"

## Practical workflow

A good working pattern is:

1. Start with `sentinel`
2. Update `CLAUDE.md` or `AGENTS.md` if debt is found
3. Do implementation work
4. Run `audit` after adding major files or directories
5. Run `watch` when debugging errors from `combined.log`

This keeps both assistants effective over the life of the project, not just on day one.

## Important difference between Claude and AGENTS-based assistants in this repo

The logic is intentionally mirrored, but the source of truth is different.

- Claude evaluates repo context against `CLAUDE.md`
- OpenCode and Codex evaluate repo context against `AGENTS.md`

That means a file can be "documented" for one assistant and still be missing for the other if the two memory files drift apart.

If you want both assistants to perform well, keep both files aligned whenever important project structure changes.

## What "good" looks like

A healthy setup in this repo looks like this:

- `CLAUDE.md` and `AGENTS.md` both contain a current `Context Map`
- Large, high-signal files are documented
- Deleted paths are removed from the maps
- `watch` can trace runtime failures back to documented areas
- The assistant is not forced to infer repo structure from scattered files alone

## Suggested team habit

Treat these skills as context hygiene tools, not just diagnostics.

- Use `sentinel` at project kickoff
- Use `audit` after structural changes
- Use `watch` during debugging
- Update both `CLAUDE.md` and `AGENTS.md` when repo structure changes materially

That is the most efficient way to keep Claude Code, OpenCode, and Codex reliable in the same repository.
