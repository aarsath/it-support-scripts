<#
.SYNOPSIS
    Lists recent Error/Warning events. Read-only.
.DESCRIPTION
    Learning/practice example. Useful when a user reports crashes,
    failed updates or an app that "just stopped working".
.PARAMETER Hours
    How far back to look. Default 24.
.EXAMPLE
    .\Get-RecentEventErrors.ps1 -Hours 48
#>
param([int]$Hours = 24)

$since = (Get-Date).AddHours(-$Hours)

foreach ($log in 'System', 'Application') {
    Write-Host "`n=== $log log: errors and warnings since $since ===" -ForegroundColor Cyan
    Get-WinEvent -FilterHashtable @{ LogName = $log; Level = 2, 3; StartTime = $since } -ErrorAction SilentlyContinue |
        Select-Object -First 20 TimeCreated, Id, ProviderName,
            @{Name = 'Message'; Expression = { ($_.Message -split "`n")[0] } } |
        Format-Table -Wrap -AutoSize
}

Write-Host "Note the time, Event ID and provider in the ticket - they are what the next engineer will search for."
