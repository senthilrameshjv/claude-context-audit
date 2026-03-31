---
description: Inspect logs with Sentinel context awareness
---

Load the `watch` skill and inspect `$ARGUMENTS` when arguments are provided. Otherwise, inspect `combined.log`.

Use `AGENTS.md` as the memory file. Keep the workflow cross-platform: use PowerShell-native commands on Windows and `.agents/sentinel/scanner.sh` on macOS/Linux when you need scanner output to confirm whether the failing area is documented.
