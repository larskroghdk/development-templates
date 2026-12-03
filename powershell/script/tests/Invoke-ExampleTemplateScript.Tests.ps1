BeforeAll {
    $templateRoot = Split-Path -Path $PSScriptRoot -Parent
    $script:scriptPath = Join-Path -Path $templateRoot -ChildPath 'Invoke-ExampleTemplateScript.ps1'
    $script:hostPath = (Get-Process -Id $PID).Path
}

Describe 'Invoke-ExampleTemplateScript' {
    It 'returns a greeting without the surrounding whitespace' {
        & $scriptPath -Name '  Ada ' | Should -Be 'Hello, Ada.'
    }
    It 'rejects a whitespace-only name' {
        $expectedMessage = '*cannot be empty or whitespace*'
        { & $scriptPath -Name '   ' } | Should -Throw -ExpectedMessage $expectedMessage
    }
    It 'exits with code 0 and writes the greeting when run with -File' {
        $output = & $hostPath -NoProfile -NonInteractive -File $scriptPath -Name 'Ada'
        $LASTEXITCODE | Should -Be 0
        $output | Should -Be 'Hello, Ada.'
    }
    It 'exits with code 1 when run with -File and invalid input' {
        $ErrorActionPreference = 'Continue'
        & $hostPath -NoProfile -NonInteractive -File $scriptPath -Name ' ' 2>&1 | Out-Null
        $LASTEXITCODE | Should -Be 1
    }
}
