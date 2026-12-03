Function Get-ExampleTemplateGreeting {

    <#
        .SYNOPSIS
        Returns a greeting for each name.

        .PARAMETER Name
        The name to greet. Leading and trailing whitespace is removed.

        .EXAMPLE
        PS> Get-ExampleTemplateGreeting -Name 'Ada'
        Hello, Ada.

        .EXAMPLE
        PS> 'Ada', 'Grace' | Get-ExampleTemplateGreeting
        Hello, Ada.
        Hello, Grace.
    #>

    [CmdletBinding()]
    [OutputType([String])]
    Param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateScript({
                If ([String]::IsNullOrWhiteSpace($_)) {
                    Throw 'Name cannot be empty or whitespace.'
                }
                $true
            })]
        [String]$Name
    )

    Process {
        "Hello, $($Name.Trim())."
    }
}
