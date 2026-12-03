# 📚 Documentation

These guides are for developers copying templates and contributors maintaining this repository.

| Guide | Purpose |
| --- | --- |
| [Getting started](getting-started.md) | Choose, copy, rename and adapt a template |
| [Validation](validation.md) | Set up development tools and run the applicable checks |
| [Repository tooling](repository-tooling.md) | Understand issue forms, pull requests, CI, security reporting and releases |

The [root README](../README.md) is the template catalogue and tested-runtime reference. [AGENTS.md](../AGENTS.md) defines coding and review standards; [CONTRIBUTING.md](../CONTRIBUTING.md) defines the contribution and release process.

## Template references

- [Python package](../python/package/README.md): installation and development tools.
- [.NET library](../dotnet/library/README.md): SDK, test runner and NuGet packaging.
- [Terraform module](../terraform/module/README.md): inputs, outputs and mock-provider tests.
- [Terraform environment](../terraform/environment/README.md): module composition, state and authentication.
- [Packer Windows](../packer/windows/README.md) and [Packer Linux](../packer/linux/README.md): Azure image builds and validation limits.
- [Ubuntu autoinstall](../cloud-init/README.md): Packer interpolation and installer validation.

PowerShell, cmd and shell usage notes are in [Getting started](getting-started.md#notes-per-template); their validation commands are in [Validation](validation.md).
