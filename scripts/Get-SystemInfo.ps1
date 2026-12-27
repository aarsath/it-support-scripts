<#
.SYNOPSIS
    Reports basic system information for a support ticket. Read-only.
.DESCRIPTION
    Learning/practice example. Collects computer name, Windows version,
    CPU, memory, disks and uptime so they can be pasted into a ticket.
.EXAMPLE
    .\Get-SystemInfo.ps1
#>

$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$uptime = (Get-Date) - $os.LastBootUpTime

Write-Host "=== System information ===" -ForegroundColor Cyan
"Computer name : $env:COMPUTERNAME"
"User          : $env:USERNAME"
"Windows       : $($os.Caption) (build $($os.BuildNumber))"
"Manufacturer  : $($computer.Manufacturer) $($computer.Model)"
"CPU           : $($cpu.Name)"
"RAM (GB)      : $([math]::Round($computer.TotalPhysicalMemory / 1GB, 1))"
"Uptime        : $($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m"

Write-Host "`n=== Disks ===" -ForegroundColor Cyan
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name = 'SizeGB'; Expression = { [math]::Round($_.Size / 1GB, 1) } },
        @{Name = 'FreeGB'; Expression = { [math]::Round($_.FreeSpace / 1GB, 1) } },
        @{Name = 'FreePercent'; Expression = { [math]::Round(100 * $_.FreeSpace / $_.Size, 1) } } |
    Format-Table -AutoSize
