<#
.SYNOPSIS
    Print the foreground window and a shallow UI Automation tree.
    Fallback diagnostic when Windows-MCP is unavailable or returns an empty tree.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\win-context.ps1
    powershell -ExecutionPolicy Bypass -File .\win-context.ps1 -Depth 3
#>
param(
    [int]$Depth = 2,
    [int]$MaxNodes = 200
)

$ErrorActionPreference = "Stop"

Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes

if (-not ("Win32Fg" -as [type])) {
    Add-Type @"
using System;
using System.Runtime.InteropServices;
public static class Win32Fg {
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
}
"@
}

$handle = [Win32Fg]::GetForegroundWindow()
if ($handle -eq [IntPtr]::Zero) {
    Write-Output "No foreground window (session may be locked)."
    exit 1
}

$root = [System.Windows.Automation.AutomationElement]::FromHandle($handle)
if ($null -eq $root) {
    Write-Output "Foreground window does not expose UI Automation."
    exit 1
}

$script:count = 0

function Show-Node {
    param($Element, [int]$Level)

    if ($script:count -ge $MaxNodes) { return }
    $script:count++

    $c = $Element.Current
    "{0}- {1} | type={2} | class={3} | id={4} | enabled={5}" -f (
        ("  " * $Level), $c.Name, $c.ControlType.ProgrammaticName,
        $c.ClassName, $c.AutomationId, $c.IsEnabled
    ) | Write-Output

    if ($Level -ge $Depth) { return }

    $walker = [System.Windows.Automation.TreeWalker]::ControlViewWalker
    $child = $walker.GetFirstChild($Element)
    while ($null -ne $child) {
        Show-Node -Element $child -Level ($Level + 1)
        if ($script:count -ge $MaxNodes) { return }
        $child = $walker.GetNextSibling($child)
    }
}

$c = $root.Current
Write-Output ("Foreground : {0}" -f $c.Name)
Write-Output ("Class      : {0}" -f $c.ClassName)
Write-Output ("ProcessId  : {0}" -f $c.ProcessId)
Write-Output ("Bounds     : {0}" -f $c.BoundingRectangle)
Write-Output "--- UI tree ---"
Show-Node -Element $root -Level 0
Write-Output ("--- nodes: {0} ---" -f $script:count)
