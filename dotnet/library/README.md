# .NET class library

A C# class library packed as a NuGet package, with an xUnit test project.

```sh
dotnet test --solution Example.Template.slnx
dotnet pack src/Example.Template --configuration Release
```

Requires the .NET 10 SDK. `global.json` allows any 10.0 SDK at or above 10.0.100 and selects Microsoft.Testing.Platform as the `dotnet test` runner, which xUnit v3 requires on .NET 10.

- Shared build settings are in `Directory.Build.props`. Warnings are errors, so NuGet audit warnings about vulnerable packages fail the build.
- `AnalysisLevel` `latest-recommended` applies to the library only. Its naming rules do not suit test method names.
- `README.md` in the project folder is the package README shown in the NuGet feed.
- The project sets no licence or repository URL. Set `PackageLicenseExpression` to the package's licence before distribution, and set `PublishRepositoryUrl` to `true` to record the git remote in the package.
- After the first release, set `EnablePackageValidation` and `PackageValidationBaselineVersion` so that `dotnet pack` fails on breaking API changes.
