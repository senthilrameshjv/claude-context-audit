---
name: audit
description: Use when the user wants a quick, low-overhead context audit of the largest repository files without running the full sentinel workflow.
compatibility: opencode, codex
metadata:
  memory-file: AGENTS.md
  platforms: windows, macos, linux
---

# Context Audit

Find the top 5 largest files in the repository and flag any that are missing from `AGENTS.md`.

## Instructions

1. Confirm `AGENTS.md` exists. If it does not, report that first.
2. Run a lightweight size audit with a platform-native workflow.
   - Prefer OpenCode filesystem tools when available.
   - If you need shell commands, avoid Bash-only syntax on Windows.
   - Exclude `.git/`, `node_modules/`, `.agents/`, `.claude/`, `.opencode/`, and other hidden directories unless the user explicitly asks for them.
3. Classify each of the top 5 files.
   - Mark `OK` when the file path or basename appears in `AGENTS.md`.
   - Mark `CONTEXT DEBT` when it is missing from `AGENTS.md`.
4. Summarize the output.
   - List files that are already documented.
   - List files that are context debt.
   - Suggest concise `AGENTS.md` entries for each flagged file.
