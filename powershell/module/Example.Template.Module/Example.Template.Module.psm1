#Requires -Version 5.1

ForEach ($functionFile in Get-ChildItem -Path $PSScriptRoot -Filter '*.ps1' -File -Recurse) {
    . $functionFile.FullName
}
