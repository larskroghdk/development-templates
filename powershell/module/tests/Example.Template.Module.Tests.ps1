BeforeAll {
    $script:moduleRoot = Join-Path -Path $PSScriptRoot -ChildPath '../Example.Template.Module'
    $script:manifestPath = Join-Path -Path $moduleRoot -ChildPath 'Example.Template.Module.psd1'
    Import-Module -Name $manifestPath -Force
}

AfterAll {
    Remove-Module -Name 'Example.Template.Module' -ErrorAction SilentlyContinue
}

Describe 'Example.Template.Module' {

    It 'imports without errors' {
        $Error.Clear()
        Import-Module -Name $manifestPath -Force
        $Error | Should -BeNullOrEmpty
    }

    It 'has a valid manifest' {
        { Test-ModuleManifest -Path $manifestPath -ErrorAction Stop } | Should -Not -Throw
    }

    It 'exports exactly the functions in Public/' {
        $publicFunctions = (Get-ChildItem -Path "$moduleRoot/Public/*.ps1").BaseName
        $exportedFunctions = (Get-Module -Name 'Example.Template.Module').ExportedFunctions.Keys

        @($exportedFunctions | Sort-Object) | Should -Be @($publicFunctions | Sort-Object)
    }
}

Describe 'Get-ExampleTemplateGreeting' {

    It 'returns a greeting without the surrounding whitespace' {
        Get-ExampleTemplateGreeting -Name '  Ada ' | Should -Be 'Hello, Ada.'
    }

    It 'returns one greeting per pipeline input' {
        'Ada', 'Grace' | Get-ExampleTemplateGreeting | Should -Be @('Hello, Ada.', 'Hello, Grace.')
    }

    It 'rejects <Case>' -ForEach @(
        @{ Case = 'an empty name'; Name = '' }
        @{ Case = 'a whitespace-only name'; Name = '   ' }
    ) {
        { Get-ExampleTemplateGreeting -Name $Name } | Should -Throw
    }
}
