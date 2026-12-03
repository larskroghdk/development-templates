---
applyTo: "**/tests/**"
---

Read the affected template's README and the relevant language section of [AGENTS.md](../../AGENTS.md) before changing tests.

Test documented behavior and failure paths. A negative test should establish that the intended validation rejected the input, rather than passing on an unrelated failure. Use the existing test framework and keep tests independent of credentials and live cloud resources.
