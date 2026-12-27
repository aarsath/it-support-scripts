<#
.SYNOPSIS
    Removes old files from the current user's temp folder.
.DESCRIPTION
    Learning/practice example. Supports -WhatIf: always preview first.
    Only touches $env:TEMP, only files older than -DaysOld, and skips
    anything in use instead of forcing it.
.PARAMETER DaysOld
    Delete files not modified for this many days. Default 7.
.EXAMPLE
    .\Clear-TempFiles.ps1 -WhatIf
.EXAMPLE
    .\Clear-TempFiles.ps1 -DaysOld 14
#>
[CmdletBinding(SupportsShouldProcess)]
param([int]$DaysOld = 7)

$cutoff = (Get-Date).AddDays(-$DaysOld)
$files = Get-ChildItem -Path $env:TEMP -File -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.LastWriteTime -lt $cutoff }

$totalMB = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1MB, 1)
Write-Host "Found $($files.Count) temp file(s) older than $DaysOld day(s), about $totalMB MB."

$removed = 0
foreach ($file in $files) {
    if ($PSCmdlet.ShouldProcess($file.FullName, 'Remove')) {
        try {
            Remove-Item -LiteralPath $file.FullName -Force -ErrorAction Stop
            $removed++
        } catch {
            Write-Host "Skipped (in use?): $($file.Name)" -ForegroundColor Yellow
        }
    }
}

Write-Host "Removed $removed file(s). Run with -WhatIf to preview without deleting."
