# OpenCode Commands

This repository exposes three OpenCode project commands from `.opencode/commands/`:

- `/sentinel` to run the full `AGENTS.md` health scan
- `/audit` to run the lightweight context audit
- `/watch [logfile]` to inspect recent log failures with Sentinel context awareness

These commands load the shared skills from `.agents/skills/` and use the shared scanners in `.agents/sentinel/`.

Use the project-level install commands in `README.md` when you want to copy this setup into a new repository.
