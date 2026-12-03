@{
    RootModule           = 'Example.Template.Module.psm1'
    ModuleVersion        = '0.1.0'
    GUID                 = 'f5281e2d-505a-4b1a-97d5-fe83f56d10aa'
    Author               = 'Template Author'
    Description          = 'Starting point for a PowerShell module.'
    PowerShellVersion    = '5.1'
    CompatiblePSEditions = @('Desktop', 'Core')
    FunctionsToExport    = @(
        'Get-ExampleTemplateGreeting'
    )
    CmdletsToExport      = @()
    VariablesToExport    = @()
    AliasesToExport      = @()
}
