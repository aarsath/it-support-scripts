<#
.SYNOPSIS
    Reports disk space and flags nearly-full drives. Read-only.
.DESCRIPTION
    Learning/practice example for "disk full" / slow-PC tickets.
.PARAMETER ThresholdPercent
    Warn when free space is below this percentage. Default 15.
.EXAMPLE
    .\Get-DiskSpaceReport.ps1 -ThresholdPercent 10
#>
param([int]$ThresholdPercent = 15)

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $freePercent = [math]::Round(100 * $_.FreeSpace / $_.Size, 1)
    [PSCustomObject]@{
        Drive       = $_.DeviceID
        SizeGB      = [math]::Round($_.Size / 1GB, 1)
        FreeGB      = [math]::Round($_.FreeSpace / 1GB, 1)
        FreePercent = $freePercent
        Status      = if ($freePercent -lt $ThresholdPercent) { 'LOW - investigate' } else { 'OK' }
    }
} | Format-Table -AutoSize

Write-Host "If a drive is LOW: check Downloads, Recycle Bin, temp files, large apps, and OneDrive sync state before deleting anything."
