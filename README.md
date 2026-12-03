# Templates

Reusable development templates for scripts, packages and infrastructure. Copy the template that fits the task, rename it, replace the greeting example with your code, and keep its tests passing.

| Template | Use it for | Runtime | Validate locally |
| --- | --- | --- | --- |
| [powershell/script](powershell/script) | A standalone automation script | Windows PowerShell 5.1, PowerShell 7 | `Invoke-Pester -Path powershell/script` |
| [powershell/module](powershell/module) | Functions shared by several scripts | Windows PowerShell 5.1, PowerShell 7 | `Invoke-Pester -Path powershell/module` |
| [cmd](cmd) | Starting a PowerShell script from Task Scheduler, a shortcut or a double-click | Windows, with Windows PowerShell 5.1 | `Invoke-Pester -Path cmd` |
| [shell/bash](shell/bash) | A Linux script that needs Bash features | Bash 5 | `bash shell/bash/tests/test.sh` |
| [shell/sh](shell/sh) | A script that must run under any POSIX `sh`, such as dash or BusyBox | dash | `POSIX_SHELL=dash bash shell/sh/tests/test.sh` |
| [python/script](python/script) | A single-file tool with no dependencies | Python 3.11, 3.14 | `cd python/script && python -m pytest tests` |
| [python/package](python/package) | An installable Python package with a command-line entry point | Python 3.11, 3.14 | see [python/package/README.md](python/package/README.md) |
| [dotnet/library](dotnet/library) | A C# class library published as a NuGet package | .NET 10 | see [dotnet/library/README.md](dotnet/library/README.md) |
| [terraform/module](terraform/module) | A reusable Terraform module for Azure | Terraform 1.7, 1.17, azurerm 5.x | see [terraform/module/README.md](terraform/module/README.md) |
| [terraform/environment](terraform/environment) | Deploying modules to an environment, with state in Azure Storage | Terraform 1.7, 1.17, azurerm 5.x | see [terraform/environment/README.md](terraform/environment/README.md) |
| [packer/windows](packer/windows) | A Windows Server image built in Azure | Packer 1.16, azure plugin 2.x | see [packer/windows/README.md](packer/windows/README.md) |
| [packer/linux](packer/linux) | An Ubuntu image built in Azure | Packer 1.16, azure plugin 2.x | see [packer/linux/README.md](packer/linux/README.md) |
| [cloud-init](cloud-init) | Unattended Ubuntu installation for Packer ISO builds | cloud-init (Ubuntu runner) | see [cloud-init/README.md](cloud-init/README.md) |
| [.github/workflows/powershell-validation.yml](.github/workflows/powershell-validation.yml) | Running PSScriptAnalyzer and Pester in another repository's CI | GitHub Actions | runs in this repository's CI |

Every template is validated in [CI](.github/workflows/ci.yml) on GitHub-hosted runners (`windows-latest`, `ubuntu-latest`). The Runtime column lists exactly what CI runs; other versions may work but are not tested.

Coding standards are in [AGENTS.md](AGENTS.md); adding, changing and retiring templates is covered in [CONTRIBUTING.md](CONTRIBUTING.md).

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
