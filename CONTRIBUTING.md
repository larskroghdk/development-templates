# Contributing

Read [AGENTS.md](AGENTS.md) for the coding standards.

The [documentation index](docs/README.md) links the adaptation guides and template references. Use the [validation guide](docs/validation.md) for local prerequisites and checks.

Use the [issue forms](https://github.com/larskroghdk/development-templates/issues/new/choose) to report bugs, propose templates or request documentation improvements. Bug reports need reproduction steps, the affected template and runtime versions. New template requests need a concrete use case in a consuming repository. Pull requests should explain the resulting behavior, actual validation results and any compatibility changes; the pull request template provides those prompts.

See [SUPPORT.md](.github/SUPPORT.md) for usage questions, [SECURITY.md](.github/SECURITY.md) for private vulnerability reporting and [CODE_OF_CONDUCT.md](.github/CODE_OF_CONDUCT.md) for participation standards.

## Adding a template

A new template needs:

- A concrete use case in a consuming repository. Templates are not added in anticipation.
- Its tests in a `tests/` folder, covering the expected behaviour and the failure paths.
- A job in `.github/workflows/ci.yml`, and a row in the catalogue in [README.md](README.md) with the runtimes CI tests.
- Dependabot coverage in `.github/dependabot.yml` if it has package dependencies.

## Changing a template

- Keep the template's tests passing, and add a test for any behaviour you add or fix.
- Update the README when usage, runtimes or validation commands change.
- Pull requests need the `CI result` check and a review from a code owner ([.github/CODEOWNERS](.github/CODEOWNERS)).

## Retiring a template

1. Mark it **Deprecated** in the README catalogue and name its replacement.
2. Remove it in the next minor release.

## Releases

Releases are annotated git tags, `vMAJOR.MINOR.PATCH`. A major release changes the inputs or behaviour of `.github/workflows/powershell-validation.yml` incompatibly. Repositories that call that workflow pin it to a commit SHA:

```yaml
jobs:
  powershell:
    permissions:
      contents: read
    uses: larskroghdk/development-templates/.github/workflows/powershell-validation.yml@<commit-sha>
    with:
      path: scripts
```

The workflow reads PSScriptAnalyzer settings from `PSScriptAnalyzerSettings.psd1` in the calling repository's root; copy this repository's file, or pass another path as `settings-path`.

When creating a GitHub release, use generated release notes and review them before publishing. [.github/release.yml](.github/release.yml) groups merged pull requests by the existing `bug`, `enhancement` and `documentation` labels, with other changes included in a final category. It does not publish releases automatically.
