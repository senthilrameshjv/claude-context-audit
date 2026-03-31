# 🛡️ Claude Sentinel: AI Context Health Engine

**Claude Sentinel** is a "Senior AI Guardian" for [Claude Code](https://claude.ai) projects. It provides a suite of custom **Slash Commands** designed to minimize "Token Tax," eliminate hallucinations, and keep your AI collaborator perfectly synced with your codebase.

In the 2026 "Vibe-Coding" era, **Context is Currency.** Sentinel ensures you don't spend it on "Ghost Links" or undocumented bloat.

---

## 🚀 One-Command Injection

Inject the Claude Sentinel assets into any new project root without checking out this repo. Run this in your terminal:

```bash
curl -L https://github.com/senthilrameshjv/claude-context-audit/archive/main.tar.gz | tar -xz --strip-components=1 "claude-context-audit-main/.claude" && echo "✅ Sentinel Injected. Run /reload in Claude Code."
```

## Reuse In New Projects

Choose project-level install for this repository's full setup.

Why this is the recommended default:

- The skills depend on project-local `AGENTS.md` and `CLAUDE.md`
- The scanners are referenced relative to the project root
- It avoids mixing one project's context map with another project's context map

### Project Install For macOS/Linux

Run this from the root of a new project:

```bash
curl -L https://github.com/senthilrameshjv/claude-context-audit/archive/main.tar.gz | tar -xz --strip-components=1 \
  "claude-context-audit-main/.claude" \
  "claude-context-audit-main/.agents" \
  "claude-context-audit-main/.opencode" \
  "claude-context-audit-main/CLAUDE.md" \
  "claude-context-audit-main/AGENTS.md"
```

### Project Install For Windows PowerShell

Run this from the root of a new project:

```powershell
$zip = Join-Path $env:TEMP 'claude-context-audit-main.zip'; Invoke-WebRequest -Uri 'https://github.com/senthilrameshjv/claude-context-audit/archive/refs/heads/main.zip' -OutFile $zip; $extract = Join-Path $env:TEMP 'claude-context-audit-main'; if (Test-Path $extract) { Remove-Item $extract -Recurse -Force }; Expand-Archive -Path $zip -DestinationPath $env:TEMP -Force; Copy-Item "$extract\claude-context-audit-main\.claude" . -Recurse -Force; Copy-Item "$extract\claude-context-audit-main\.agents" . -Recurse -Force; Copy-Item "$extract\claude-context-audit-main\.opencode" . -Recurse -Force; Copy-Item "$extract\claude-context-audit-main\CLAUDE.md" . -Force; Copy-Item "$extract\claude-context-audit-main\AGENTS.md" . -Force
```

### What You Get

- Claude Code skills in `.claude/skills/`
- Shared OpenCode and Codex skills in `.agents/skills/`
- Shared scanners in `.agents/sentinel/`
- OpenCode slash commands in `.opencode/commands/`
- Starter memory files in `CLAUDE.md` and `AGENTS.md`

After installation:

- In Claude Code, run `/reload`
- In OpenCode, restart or reopen the project if commands do not appear immediately
- Update `CLAUDE.md` and `AGENTS.md` to match the new project's actual structure



---

## 🧠 Core Capabilities

### 1. `/sentinel` — The Health Guardian
Audits your project's "Context Debt" and provides a letter grade (A-F).
* **Ghost Buster:** Flags dead links in `CLAUDE.md` to prevent hallucinations.
* **Token Weight:** Identifies "Heavy" files (>1,000 tokens) that eat your context window.
* **Map Validation:** Ensures your `## Context Map` is up-to-date and readable.

### 2. `/watch [logfile]` — The Frontline Bodyguard
Monitors your logs (e.g., `combined.log`) in real-time.
* **Auto-Lookup:** When an error occurs, it automatically finds the failing file.
* **Sentinel Sync:** Cross-references errors with the Sentinel Engine to warn you if the failing code is "undocumented or stale" before suggesting a fix.

### 3. `/audit` — The Initial Probe
A lightweight version of the scanner that finds the top 5 largest files and checks for their presence in your project documentation.

---

## 🛠️ Required Setup: The "GPS"

For the Sentinel to work at 100% efficiency, your `CLAUDE.md` must contain a `## Context Map` section. This acts as the "Map of the World" for the AI.

**Example `CLAUDE.md` entry:**
```markdown
## Context Map
- src/api/           # Core backend endpoints
- workflows/         # n8n/Automation JSON logic
- .claude/sentinel/  # Sentinel Engine (meta)
```

---

## 🧹 Maintenance Commands

Use these built-in Claude Code commands alongside Sentinel to stay lean:

| Command | When to use? | Token Impact |
| :--- | :--- | :--- |
| **`/compact`** | When a session gets long but you're on the same task. | Moderate Savings |
| **`/clear`** | When switching from one feature to a completely different one. | Massive Savings |
| **`/reload`** | After injecting new Sentinel skills. | Essential |

---

## 📁 Directory Structure

```text
.claude/
├── skills/
│   ├── sentinel/    # The /sentinel orchestrator (SKILL.md)
│   ├── watch/       # The /watch log monitor (SKILL.md)
│   └── audit/       # The /audit lightweight probe (SKILL.md)
└── sentinel/
    └── scanner.sh   # The core bash engine (The "Brain")
```

---

### 💡 Pro-Tip
Add the injection command as a shell alias in your `.zshrc` or `.bashrc` for instant deployment:
`alias sentinel-inject='curl -L https://github.com/senthilrameshjv/claude-context-audit/archive/main.tar.gz | tar -xz --strip-components=1 "claude-context-audit-main/.claude"'`

---

## OpenCode And Codex Support

This repository also includes an OpenCode-friendly setup built on the same `AGENTS.md` and `.agents/...` foundation used by ChatGPT Codex.

- Use `AGENTS.md` at the repository root for OpenCode and Codex repository instructions.
- Use `.agents/skills/` for repo-local skills that OpenCode and Codex can both discover.
- Use `.opencode/commands/` for OpenCode slash-command wrappers such as `/sentinel`, `/audit`, and `/watch`.
- Use `.agents/sentinel/scanner.sh` on macOS/Linux.
- Use `.agents/sentinel/scanner.ps1` on Windows.

The Claude, OpenCode, and Codex integrations are additive and coexist in the same repo:

- Claude uses `CLAUDE.md` and `.claude/...`
- OpenCode uses `AGENTS.md`, `.agents/...`, and `.opencode/commands/...`
- Codex uses `AGENTS.md` and `.agents/...`
