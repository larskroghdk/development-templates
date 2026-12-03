# 🚀 Choosing and adapting a template

Start with the [template catalogue](../README.md). Choose a script for a standalone task, a module or package for shared code, and an infrastructure template for provisioning resources or building images. The catalogue lists the runtime versions exercised by CI.

## Copy the files you need

Copy the selected template folder into the consuming repository, including its `tests/` folder and any template README. Keep a record of the source commit so you can compare later fixes. Copies are maintained independently; updating this repository does not update them.

Most templates stand alone. These combinations need extra files:

- The cmd launcher needs the PowerShell script beside it. Copy `Invoke-ExampleTemplateScript.ps1` from [powershell/script](../powershell/script), or update the launcher's target to your script. Set script arguments in the launcher; it does not forward arguments supplied to the cmd file.
- The Terraform environment calls a sibling module. Copy both [terraform/environment](../terraform/environment) and [terraform/module](../terraform/module), preserving their relationship, or replace the module source as described in the environment README.
- Copy the repository's [PSScriptAnalyzer settings](../PSScriptAnalyzerSettings.psd1) if you want the same PowerShell analysis rules in the consuming repository. The Python script has no runtime dependencies; its development checks use the configuration in [python/package/pyproject.toml](../python/package/pyproject.toml), which you can adapt for the consuming repository.

Rename files and identifiers consistently, replace the greeting behavior, and update the tests to assert your intended behavior. Replace author and package metadata where applicable. Keep the validation that still applies and delete unused template parts.

## Editor setup

Open the repository folder in VS Code and install the recommended extensions (**Extensions: Show Recommended Extensions**). The workspace settings apply `.editorconfig`, use the repository's PSScriptAnalyzer settings, and format Python with ruff and Terraform with `terraform fmt` on save, with the same configuration CI uses.

## Renaming a template

The placeholder names are consistent so they can be replaced with find and replace:

| Placeholder | Used in |
| --- | --- |
| `Example.Template` | PowerShell module, .NET namespace and package |
| `ExampleTemplate` | PowerShell command nouns |
| `example_template` | Python modules |
| `example-template` | Shell, cmd and Python command names, Packer templates, Terraform module test values |
| `example` | Terraform environment workload name, state key and state storage account (`stexampleterraformstate`, which must stay within 24 lowercase letters and digits) |

After renaming a PowerShell module, give the manifest a new `GUID` with `New-Guid`.

## Notes per template

### PowerShell script and module

- Scripts set `$ErrorActionPreference = 'Stop'` and `Set-StrictMode`. An unhandled error ends the script, and `powershell.exe -File` then exits with code 1, which the scheduler or caller sees.
- Functions do not set `$ErrorActionPreference`: doing so overrides the caller's `-ErrorAction`.
- The module loads every `.ps1` file below its folder, so `Public/` and an optional `Private/` work without extra code. Exports are listed once, in `FunctionsToExport` in the manifest.

### cmd

- The launcher runs the PowerShell script that sits next to it and returns that script's exit code.
- It does not forward its own arguments. cmd.exe expands `%*` before it parses the line, so an argument containing `&` or `|` would run as a separate command. Put the script's parameters in the launcher.
- It calls `powershell.exe` by full path because cmd.exe looks for programs in the current directory before `PATH`.
- It does not pass `-ExecutionPolicy Bypass`; the machine's policy applies. Add it only when a policy you do not control blocks the script.

### Shell

- Exit codes: 0 success, 1 runtime failure, 2 usage error. Errors go to stderr.
- Use `mktemp` with `trap '...' EXIT` when the script needs temporary files.
- `shell/sh` uses only POSIX features. ShellCheck checks it as POSIX `sh` because of its `#!/bin/sh` line.

### Python

- `python/script` uses only the standard library and needs no installation.
- Invalid input is reported through `argparse`, which prints the usage line and exits with code 2 instead of a traceback.

## Validate the adapted copy

Run the relevant checks from [Validation](validation.md) before and after adapting a template. Update paths and package names in the consuming repository's CI. For infrastructure templates, read the template README before running a deployment or image build; local validation is not a deployment test.

When contributing changes back here, follow [CONTRIBUTING.md](../CONTRIBUTING.md) and [AGENTS.md](../AGENTS.md).
