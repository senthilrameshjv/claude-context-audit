---
description: Run the AGENTS.md repository health scan
---

Load the `sentinel` skill and execute it for this repository.

Use `AGENTS.md` as the memory file. Run the platform-native scanner from the repo root: `.agents/sentinel/scanner.ps1` on Windows and `.agents/sentinel/scanner.sh` on macOS/Linux. Report the health grade, dead links, and the heaviest undocumented files.
