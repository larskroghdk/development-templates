# ⚙️ Repository tooling

The repository's GitHub configuration supports contribution and validation. Copy a template's implementation and tests into a consuming repository; select repository tooling separately to match that repository's needs.

## Issues and pull requests

The [issue chooser](https://github.com/larskroghdk/development-templates/issues/new/choose) provides bug, feature and documentation forms from [ISSUE_TEMPLATE](../.github/ISSUE_TEMPLATE). Blank issues remain available for usage questions. The forms apply the existing `bug`, `enhancement` and `documentation` labels.

The [pull request template](../.github/pull_request_template.md) asks for resulting behavior, actual validation and compatibility changes. [CODEOWNERS](../.github/CODEOWNERS) identifies the reviewer; requiring that review in GitHub is a branch-protection or ruleset setting, not something the file enforces by itself. Follow [CONTRIBUTING.md](../CONTRIBUTING.md) for the repository's review requirements.

## CI and the reusable workflow

[ci.yml](../.github/workflows/ci.yml) runs on pull requests, pushes to `main` and manual dispatch. For pull requests, changes inside template folders select the affected families. Non-Markdown changes outside those folders select all families; Markdown changes outside template folders select none. A Markdown change inside a template folder still selects that family. The workflow and secret checks run independently of that selection. Pushes and manual runs validate every family.

The `CI result` job aggregates the job results and fails if a dependency failed or was cancelled. A skipped unchanged family is not reported as a successful test run.

[powershell-validation.yml](../.github/workflows/powershell-validation.yml) is the reusable workflow. It accepts `path` and `settings-path`, runs Pester on both PowerShell hosts and runs PSScriptAnalyzer on PowerShell 7. The caller needs a PSScriptAnalyzer settings file. [CONTRIBUTING.md](../CONTRIBUTING.md#releases) shows how to call it with a commit SHA.

The local [install-validation-tools action](../.github/actions/install-validation-tools/action.yml) installs actionlint, gitleaks and zizmor archives for Linux x64 under `$RUNNER_TEMP/bin`. Its six required inputs supply each version and SHA-256 checksum; the CI job holds those pins. Checksums are verified before extraction, and CI invokes each tool by its explicit path without modifying `GITHUB_PATH`. It does not install Terraform, TFLint, Packer or language dependencies.

## Dependency maintenance and releases

[Dependabot](../.github/dependabot.yml) checks GitHub Actions, NuGet, Python development dependencies and Terraform providers weekly. Downloaded tools and PowerShell modules have manually maintained pins; [AGENTS.md](../AGENTS.md#tool-versions-to-update-by-hand) lists their locations. Review and validate dependency updates before merging.

[release.yml](../.github/release.yml) categorizes generated release notes by existing pull request labels and includes unmatched changes. It does not create tags, publish packages or publish releases. Tagging, compatibility and review requirements are in [CONTRIBUTING.md](../CONTRIBUTING.md#releases).

## Contributor and assistant guidance

[AGENTS.md](../AGENTS.md) is the source of coding standards. [Copilot's repository instructions](../.github/copilot-instructions.md) point to those standards; [path-specific instructions](../.github/instructions) add test and workflow review guidance. The [.github contribution file](../.github/CONTRIBUTING.md) points to the canonical root guide.

The [independent reviewer](../.claude/agents/senior-code-reviewer.md) inspects the actual repository and reports evidence-based findings. Its [command guard](../.claude/hooks/Assert-ReviewerCommand.ps1) permits exact validation/status commands and rejects flexible shell commands. Read, Grep and Glob provide flexible file inspection; the guard is not a general shell sandbox.

## Security, support and conduct

Use [SECURITY.md](../.github/SECURITY.md) for private vulnerability reporting, [SUPPORT.md](../.github/SUPPORT.md) for usage questions and troubleshooting context, and [CODE_OF_CONDUCT.md](../.github/CODE_OF_CONDUCT.md) for participation and moderation. Do not report vulnerabilities through public bug forms.
