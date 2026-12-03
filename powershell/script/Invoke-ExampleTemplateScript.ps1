#Requires -Version 5.1

<#
    .SYNOPSIS
    Writes a greeting for a name.

    .PARAMETER Name
    The name to greet. Leading and trailing whitespace is removed.

    .EXAMPLE
    PS> .\Invoke-ExampleTemplateScript.ps1 -Name 'Ada'
    Hello, Ada.
#>

[CmdletBinding()]
[OutputType([String])]
Param(
    [Parameter(Mandatory)]
    [ValidateScript({
            If ([String]::IsNullOrWhiteSpace($_)) {
                Throw 'Name cannot be empty or whitespace.'
            }
            $true
        })]
    [String]$Name
)

Set-StrictMode -Version Latest

$ErrorActionPreference = 'Stop'

"Hello, $($Name.Trim())."
