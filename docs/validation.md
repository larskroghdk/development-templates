# ✅ Validation

Run checks for every affected template before submitting a change. The [catalogue](../README.md) lists the runtimes CI exercises, and [ci.yml](../.github/workflows/ci.yml) records the current tool versions and complete command sequences. Commands below start at the repository root unless stated otherwise.

## PowerShell and cmd

Use a fresh session for each PowerShell host. Install the exact Pester and PSScriptAnalyzer versions specified in [powershell-validation.yml](../.github/workflows/powershell-validation.yml) if they are missing. Pester installation uses `-SkipPublisherCheck` because the Windows-bundled version has a different publisher.

Run analysis in PowerShell 7:

```powershell
Import-Module PSScriptAnalyzer -RequiredVersion 1.24.0 -ErrorAction Stop
$analysisPaths = './powershell', './cmd', './.claude', './PSScriptAnalyzerSettings.psd1'
$findings = ForEach ($path In $analysisPaths) {
    Invoke-ScriptAnalyzer -Path $path -Recurse -Settings ./PSScriptAnalyzerSettings.psd1
}
$findings | Format-Table -AutoSize -Wrap
If ($findings) { Throw 'PSScriptAnalyzer reported findings.' }
```

These paths cover the repository's PowerShell sources and settings without analyzing generated scripts inside a Python virtual environment. CI analyzes its clean checkout from the repository root.

Run tests in both Windows PowerShell 5.1 and PowerShell 7:

```powershell
Import-Module Pester -RequiredVersion 6.2.0 -ErrorAction Stop
$configuration = New-PesterConfiguration
$configuration.Run.Path = './powershell', './cmd', './.claude'
$configuration.Run.Exit = $true
Invoke-Pester -Configuration $configuration
```

The cmd tests run only on Windows. The `.claude` tests cover the independent reviewer's command guard. Pester's temporary registry fixtures need access to the current user's registry; an access-denied error during fixture setup is an execution limitation, not evidence that template behavior passed or failed.

## Python

Use Python 3.11 or later and pip 25.1 or later. Create an isolated development environment:

```sh
python -m venv .venv
. .venv/bin/activate
python -m pip install --group python/package/pyproject.toml:dev -e python/package
```

On Windows, activate the environment with `.\.venv\Scripts\Activate.ps1` in PowerShell instead of the Bash activation command. The development tools are pinned in [pyproject.toml](../python/package/pyproject.toml).

With that environment active, run these Bash commands:

```sh
(cd python/package && ruff check . && ruff format --check .)
(cd python/script && ruff check --config ../package/pyproject.toml .)
(cd python/script && ruff format --check --config ../package/pyproject.toml .)
mypy --config-file python/package/pyproject.toml python/package/src python/package/tests
(cd python/script && mypy --config-file ../package/pyproject.toml .)
(cd python/package && python -m pytest)
(cd python/script && python -m pytest tests)
example-template Ada
```

The final command should print `Hello, Ada.`. CI additionally builds a wheel, installs it and checks the installed console entry point; a passing editable-install test does not establish that the wheel is complete.

## Shell

Run in Bash with ShellCheck and dash installed:

```sh
shellcheck shell/*/*.sh shell/*/tests/*.sh
bash shell/bash/tests/test.sh
POSIX_SHELL=dash bash shell/sh/tests/test.sh
```

The test harnesses pass the template path as one argument so paths containing spaces work. Running the POSIX suite with another shell does not establish dash compatibility.

## .NET and infrastructure

| Template | Prerequisites and validation |
| --- | --- |
| [.NET library](../dotnet/library/README.md) | .NET 10 SDK; formatting, Microsoft.Testing.Platform tests and NuGet packing |
| [Terraform module](../terraform/module/README.md) and [environment](../terraform/environment/README.md) | Terraform, azurerm provider and TFLint; formatting, initialization, validation, lint and mock-provider tests |
| [Packer Windows](../packer/windows/README.md) and [Linux](../packer/linux/README.md) | Packer and its Azure plugin; formatting and valid/invalid input checks |
| [cloud-init](../cloud-init/README.md) | cloud-init and PyYAML on Linux; render the template, validate its schema and check key/password settings |

Follow the linked README from each template directory. Terraform tests use mocked providers and no cloud credentials, but initialization still needs access to a provider package or configured mirror. Packer validation does not build an image. The cloud-init schema test does not validate every installer setting. Real builds or installations are separate integration checks.

## Workflows and reporting results

Run `actionlint` after changing a workflow. CI also runs zizmor against the workflows and local validation action, and gitleaks against Git history. Their pinned versions and archive checksums are in [ci.yml](../.github/workflows/ci.yml).

Report commands, tool versions and actual results in the pull request. List unavailable tools, blocked checks and unexecuted integration tests separately. The [independent review](../.claude/agents/senior-code-reviewer.md) is required before declaring template changes complete; its shell guard permits only the explicitly listed commands.
