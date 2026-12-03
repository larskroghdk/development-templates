BeforeAll {
    $hooksRoot = Split-Path -Path $PSScriptRoot -Parent
    $script:hookPath = Join-Path -Path $hooksRoot -ChildPath 'Assert-ReviewerCommand.ps1'
    $script:hostPath = (Get-Process -Id $PID).Path
    Function Invoke-ReviewerHook {
        Param([String]$HookInput)
        $ErrorActionPreference = 'Continue'
        $HookInput | & $hostPath -NoProfile -NonInteractive -File $hookPath 2>$null
        $LASTEXITCODE
    }
    Function ConvertTo-HookInput {
        Param([String]$Command)
        @{ tool_input = @{ command = $Command } } | ConvertTo-Json -Compress
    }
}

Describe 'Assert-ReviewerCommand' {
    It 'allows <Command>' -ForEach @(
        @{ Command = 'git status --porcelain' }
        @{ Command = 'bash shell/bash/tests/test.sh' }
        @{ Command = 'bash shell/sh/tests/test.sh' }
        @{ Command = 'pwsh -NoProfile -Command "Invoke-ScriptAnalyzer -Path . -Recurse -Settings ./PSScriptAnalyzerSettings.psd1"' }
        @{ Command = 'pwsh -NoProfile -Command ''Import-Module Pester -RequiredVersion 6.2.0 -ErrorAction Stop; $c = New-PesterConfiguration; $c.Run.Path = "./powershell", "./cmd", "./.claude"; $c.Run.Exit = $true; Invoke-Pester -Configuration $c''' }
        @{ Command = 'powershell.exe -NoProfile -Command ''Import-Module Pester -RequiredVersion 6.2.0 -ErrorAction Stop; $c = New-PesterConfiguration; $c.Run.Path = "./powershell", "./cmd", "./.claude"; $c.Run.Exit = $true; Invoke-Pester -Configuration $c''' }
    ) {
        Invoke-ReviewerHook -HookInput (ConvertTo-HookInput -Command $Command) | Should -Be 0
    }
    It 'blocks <Command>' -ForEach @(
        @{ Command = 'rg --hostname-bin=calc.exe --hyperlink-format=default x README.md' }
        @{ Command = 'git diff --ext-diff' }
        @{ Command = 'git show --textconv HEAD:README.md' }
        @{ Command = 'git grep -n -o Throw -- powershell' }
        @{ Command = 'git log --oneline -5 | wc -l' }
        @{ Command = 'gh run view 1 --log-failed' }
        @{ Command = 'python -B python/script/example_template_script.py Ada' }
        @{ Command = 'git status --porcelain --short' }
        @{ Command = 'git status --porcelain > status.txt' }
        @{ Command = 'git status --porcelain | wc -l' }
        @{ Command = 'git status --porcelain ' }
        @{ Command = "git status --porcelain`n" }
        @{ Command = 'GIT STATUS --porcelain' }
        @{ Command = '' }
        @{ Command = 'rm -rf powershell' }
        @{ Command = 'git status; rm -rf powershell' }
        @{ Command = 'git status || rm -rf powershell' }
        @{ Command = 'git grep -Ocalc.exe Throw' }
        @{ Command = 'git grep --open-files-in-pager=calc.exe Throw' }
        @{ Command = 'git grep --op=calc.exe Throw' }
        @{ Command = 'git diff --out=changes.txt' }
        @{ Command = 'find . -name *.ps1 -delete' }
        @{ Command = 'rg --pre calc.exe Throw' }
        @{ Command = 'gh api repos' }
        @{ Command = 'grep -r Throw $(rm -rf powershell)' }
        @{ Command = 'pwsh -NoProfile -Command "Invoke-ScriptAnalyzer -Path . -Recurse -Fix"' }
        @{ Command = 'pwsh -NoProfile -Command "Invoke-Pester -Path (Remove-Item -Path ./cmd)"' }
        @{ Command = 'python -B -m pytest --junitxml=report.xml' }
    ) {
        Invoke-ReviewerHook -HookInput (ConvertTo-HookInput -Command $Command) | Should -Be 2
    }
    It 'blocks malformed or non-string input: <HookInput>' -ForEach @(
        @{ HookInput = 'not json' }
        @{ HookInput = '{}' }
        @{ HookInput = '{"tool_input":{}}' }
        @{ HookInput = '{"tool_input":{"command":null}}' }
        @{ HookInput = '{"tool_input":{"command":42}}' }
        @{ HookInput = '{"tool_input":{"command":["git status --porcelain"]}}' }
    ) {
        Invoke-ReviewerHook -HookInput $HookInput | Should -Be 2
    }
}
