# Repository standards

This repository holds starter templates. Each template is copied into another repository and adapted, so it must be correct, small, and easy to delete parts of. [README.md](README.md) lists the templates and how to validate each one; [CONTRIBUTING.md](CONTRIBUTING.md) covers adding, changing and retiring them.

## Layout

- One folder per language, one subfolder per template: `powershell/script`, `python/package`, `dotnet/library`.
- Every template keeps its tests in a `tests/` folder inside the template.
- Each template is self-contained except `terraform/environment`, which composes the sibling `terraform/module`; copy both folders together or replace the module source. Code repeated across templates (the greeting example, the CLI shape) is intentional; duplication inside one template is not.

## Rules for every file

- No explanatory comments in code, configuration or workflow files. Put the reasoning in the README or in this file. Public APIs keep their language's documentation format: PowerShell comment-based help, Python docstrings, C# XML documentation.
- No file header blocks with file name, author, version or date; git records those.
- No placeholder code that does nothing, and no result fields that never change (such as `Success = $true`). Report failure through exceptions and exit codes.
- UTF-8, LF line endings, final newline. `.cmd` and `.bat` files use CRLF because cmd.exe misreads labels in LF files. `.gitattributes` enforces both.
- Keep PowerShell files ASCII: Windows PowerShell 5.1 reads a UTF-8 file without a byte order mark as the system code page.
- Lines up to 100 characters in code, configuration and workflow files. Markdown is exempt: paragraphs are one line each and editors wrap them. Other exceptions: a cmd.exe command line (continuations with `^` are fragile), and string literals such as URLs, regular expressions and validation messages, which are harder to read and search when split.
- No secrets, tokens or real hostnames, including in tests and examples.

## PowerShell

- Compatible with Windows PowerShell 5.1 and PowerShell 7. CI runs both.
- House style: PascalCase keywords (`Function`, `Param`, `If`, `ForEach`, `Throw`), OTBS braces, 4-space indentation, comment-based help inside the function. `PSScriptAnalyzerSettings.psd1` reports PSScriptAnalyzer's error and warning rules and the formatting rules it lists; casing of keywords and comment-based help are checked in review.
- Scripts set `Set-StrictMode -Version Latest` and `$ErrorActionPreference = 'Stop'`. Functions and `.psm1` files do not, because that overrides the caller's `-ErrorAction`.
- Do not wrap code in `Try { } Catch { Write-Error; Throw }`. With `Stop` in effect, `Write-Error` throws a new `WriteErrorException` that replaces the original exception, and the `Throw` never runs. Catch only what you handle.
- Use `[ValidateScript({ If (...) { Throw 'message' }; $true })]` when a parameter needs a readable validation message; Windows PowerShell 5.1 has no `ErrorMessage` property on validation attributes.
- Pester 6 tests. Variables set in `BeforeAll` and used in `It` blocks are `$script:` scoped, which also avoids PSScriptAnalyzer's unused-variable false positive.
- A test that runs a native command with `2>&1` or `2>$null` sets `$ErrorActionPreference = 'Continue'` inside the test. Windows PowerShell 5.1 turns redirected native stderr into error records, and the Actions `powershell` shell sets `Stop`, which makes them terminating.
- Errors raised while a `.psm1` loads are non-terminating and reach only `$Error`, not `-ErrorVariable` or the error stream of `Import-Module`. The module test clears `$Error` and checks it after importing.
- CI installs Pester with `-SkipPublisherCheck` because Windows ships Pester 3.4 signed by Microsoft, while current releases are signed by the Pester project.

## Python

- `requires-python = ">=3.11"`. The script template uses only the standard library.
- `ruff` (lint and format), `mypy --strict` and `pytest`, configured in `python/package/pyproject.toml`. CI applies the same configuration to `python/script`. `known-first-party` names both templates' modules, because ruff otherwise detects first-party modules from the folder it runs in, and VS Code runs it from the repository root.
- `main(argv: Sequence[str] | None = None) -> int` so tests can call it. Usage errors go through `parser.error` (exit code 2). Logging goes to stderr; results go to stdout.

## .NET

- `net10.0`, nullable enabled, warnings as errors. `AnalysisLevel latest-recommended` on shipped projects.
- xUnit v3 tests in `tests/`, run by Microsoft.Testing.Platform. `global.json` selects that runner; the .NET 10 SDK no longer runs xUnit v3 through VSTest. Use `dotnet test --solution`.

## Shell

- Bash: `set -euo pipefail`. POSIX `sh`: `set -eu` and no Bash syntax, including `local` and `[[ ]]`.
- Exit codes: 0 success, 1 runtime failure, 2 usage error. Messages go to stderr.
- ShellCheck must pass with no disable directives.
- No `\` line continuations. Keep lines short by building the command in an array or a variable, or by splitting it into separate statements.
- Each template's tests are a Bash script in its `tests/` folder that passes the script path as one argument, so paths with spaces work.

## cmd

- `.cmd` files only launch a PowerShell script; logic belongs in PowerShell. See the [cmd notes](docs/getting-started.md#cmd) for why arguments are not forwarded.

## Terraform and Packer

- Pin `required_version` and provider or plugin versions to a major version.
- Validate inputs with `validation` blocks; mark secret inputs `sensitive`.
- No credentials in templates. Terraform modules declare no `provider` block.
- Terraform tests use `mock_provider` so they run without cloud access.
- Packer templates have a `tests/validate.sh` that validates the template and checks that invalid input is rejected.

## GitHub Actions

- Pin external actions to a full commit SHA. Local actions use repository-relative paths. Dependabot updates the SHAs.
- Workflow-level `permissions: {}`; each job requests only what it needs.
- `persist-credentials: false` on checkout, and `timeout-minutes` on every job.
- Pass inputs and contexts to `run:` steps through `env`, never as `${{ }}` inside the script.
- Tools downloaded from GitHub releases (actionlint, gitleaks, TFLint, zizmor) are pinned by version and verified by SHA-256. PowerShell modules, pip and the Python development tools are pinned to exact versions from their registries without a hash check.
- Use GitHub-owned actions and actions from verified creators. Download other tools instead, as CI does for TFLint.
- zizmor audits this repository's workflows. `.github/zizmor.yml` disables `self-repository` because actionlint does not yet accept the `$/` syntax it recommends.
- The only required status check is `CI result`, which fails if any job failed or was cancelled. Jobs for unchanged template families are skipped.

## Tool versions to update by hand

Dependabot covers actions, NuGet, pip and Terraform providers. These are pinned in workflow files and need manual updates:

- `.github/workflows/powershell-validation.yml`: Pester, PSScriptAnalyzer.
- `.github/workflows/ci.yml`: Terraform, TFLint, Packer, actionlint, gitleaks, zizmor (each downloaded tool with its SHA-256), pip.
- `packer/windows/example-template.pkr.hcl`, `packer/linux/example-template.pkr.hcl`: azure plugin.

## Review

Before declaring a change complete, run the validation for every affected template (see [README.md](README.md)) and the `senior-code-reviewer` agent in `.claude/agents/`.
