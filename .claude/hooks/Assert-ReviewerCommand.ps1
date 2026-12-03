#Requires -Version 5.1

Set-StrictMode -Version Latest

$ErrorActionPreference = 'Stop'

$allowedCommands = @(
    'git status --porcelain'
    'bash shell/bash/tests/test.sh'
    'bash shell/sh/tests/test.sh'
    'pwsh -NoProfile -Command "Invoke-ScriptAnalyzer -Path . -Recurse -Settings ./PSScriptAnalyzerSettings.psd1"'
    'pwsh -NoProfile -Command ''Import-Module Pester -RequiredVersion 6.2.0 -ErrorAction Stop; $c = New-PesterConfiguration; $c.Run.Path = "./powershell", "./cmd", "./.claude"; $c.Run.Exit = $true; Invoke-Pester -Configuration $c'''
    'powershell.exe -NoProfile -Command ''Import-Module Pester -RequiredVersion 6.2.0 -ErrorAction Stop; $c = New-PesterConfiguration; $c.Run.Path = "./powershell", "./cmd", "./.claude"; $c.Run.Exit = $true; Invoke-Pester -Configuration $c'''
)

Try {
    $hookInput = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $command = $hookInput.tool_input.command
    If ($command -is [String] -and $allowedCommands -ccontains $command) {
        Exit 0
    }
    [Console]::Error.WriteLine('Blocked: command is not on the exact allowlist.')
    Exit 2
} Catch {
    [Console]::Error.WriteLine("Blocked: could not check the command: $($_.Exception.Message)")
    Exit 2
}
