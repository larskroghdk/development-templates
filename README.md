# 🧰 Templates

[![CI](https://github.com/larskroghdk/development-templates/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/larskroghdk/development-templates/actions/workflows/ci.yml)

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

## Documentation

- [Getting started](docs/getting-started.md): copy, rename and adapt a template, including editor setup and language-specific notes.
- [Validation](docs/validation.md): local checks, prerequisites and CI coverage.
- [Repository tooling](docs/repository-tooling.md): issue forms, pull requests, automation, security reporting and releases.

The [documentation index](docs/README.md) links the guides and the template-specific references.
