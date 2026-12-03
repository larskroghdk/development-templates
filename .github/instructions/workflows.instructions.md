---
applyTo: ".github/workflows/**,.github/actions/**"
---

Follow the GitHub Actions section of [AGENTS.md](../../AGENTS.md). Local actions use repository-relative paths; external actions must be pinned to full commit SHAs.

Check that changed-template detection selects every affected family and that `CI result` retains all required job dependencies. Pass dynamic values to scripts through environment variables. Preserve downloaded-tool integrity verification when moving steps into local actions.
