<#
.SYNOPSIS
    Install the Agent Skills in this repository into OpenCode (or a custom directory).

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target "$env:USERPROFILE\.claude\skills"

.NOTES
    Repository: https://github.com/XQS154921/skillpilot
    This file is ASCII-only on purpose, so Windows PowerShell 5.1 can parse it.
#>
[CmdletBinding()]
param(
    [string]$Target = (Join-Path $env:USERPROFILE ".config\opencode\skills")
)

$ErrorActionPreference = "Stop"

$source = Join-Path $PSScriptRoot "skills"
if (-not (Test-Path -LiteralPath $source)) {
    throw "Cannot find skills directory: $source"
}

New-Item -ItemType Directory -Force -Path $Target | Out-Null

$skills = Get-ChildItem -LiteralPath $source -Directory
foreach ($skill in $skills) {
    $dest = Join-Path $Target $skill.Name
    if (Test-Path -LiteralPath $dest) {
        Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -LiteralPath $skill.FullName -Destination $Target -Recurse -Force
    Write-Host ("  installed  {0}" -f $skill.Name)
}

Write-Host ""
Write-Host ("Done: {0} skills -> {1}" -f $skills.Count, $Target)
Write-Host "Reload OpenCode (or run /reload) to pick them up."
