BeforeDiscovery {
    $script:isWindowsHost = [Environment]::OSVersion.Platform -eq 'Win32NT'
}

Describe 'example-template.cmd' -Skip:(-not $isWindowsHost) {
    BeforeAll {
        $script:templateRoot = Split-Path -Path $PSScriptRoot -Parent
    }
    BeforeEach {
        $folderName = 'launcher & folder ' + [Guid]::NewGuid()
        $launcherDirectory = New-Item -Path $TestDrive -Name $folderName -ItemType Directory
        $script:launcherFolder = $launcherDirectory.FullName
        Copy-Item -LiteralPath "$templateRoot/example-template.cmd" -Destination $launcherFolder
        $script:launcherPath = Join-Path -Path $launcherFolder -ChildPath 'example-template.cmd'
        $targetScriptName = 'Invoke-ExampleTemplateScript.ps1'
        $script:targetScriptPath = Join-Path -Path $launcherFolder -ChildPath $targetScriptName
        Set-Content -LiteralPath $targetScriptPath -Value 'Param($Name) "Hello, $Name."'
    }
    It 'runs the script beside it with the parameters in the launcher and exits with code 0' {
        $output = & $launcherPath
        $LASTEXITCODE | Should -Be 0
        $output | Should -Be 'Hello, World.'
    }
    It 'does not forward its own arguments' {
        $output = & $launcherPath 'Ada'
        $LASTEXITCODE | Should -Be 0
        $output | Should -Be 'Hello, World.'
    }
    It 'returns the exit code of the script' {
        Set-Content -LiteralPath $targetScriptPath -Value 'Param($Name) exit 3'
        & $launcherPath | Out-Null
        $LASTEXITCODE | Should -Be 3
    }
}
