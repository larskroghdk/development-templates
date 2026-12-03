@echo off
setlocal EnableExtensions DisableDelayedExpansion

"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -File "%~dp0Invoke-ExampleTemplateScript.ps1" -Name "World"
exit /b %ERRORLEVEL%
