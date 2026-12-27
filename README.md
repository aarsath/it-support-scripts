# IT Support Scripts and Runbooks

PowerShell examples and troubleshooting runbooks for IT support learning and practice.

> **Honest scope:** This is a learning and portfolio repository. The scripts and runbooks are practice examples for common helpdesk scenarios, written to show how I approach structured troubleshooting. They are not presented as production tools from a workplace, and they should be tested in a lab or on your own machine before any real use.

## PowerShell examples

| Script | What it does |
| --- | --- |
| [`scripts/Get-SystemInfo.ps1`](scripts/Get-SystemInfo.ps1) | Reports computer name, Windows version, CPU, RAM, disks and uptime. Read-only. |
| [`scripts/Test-NetworkConnectivity.ps1`](scripts/Test-NetworkConnectivity.ps1) | Checks IP configuration, gateway, DNS and internet reachability step by step. Read-only. |
| [`scripts/Get-DiskSpaceReport.ps1`](scripts/Get-DiskSpaceReport.ps1) | Shows free/used space per drive and flags drives below a threshold. Read-only. |
| [`scripts/Get-RecentEventErrors.ps1`](scripts/Get-RecentEventErrors.ps1) | Lists recent Error/Warning events from the System and Application logs. Read-only. |
| [`scripts/Clear-TempFiles.ps1`](scripts/Clear-TempFiles.ps1) | Removes old files from the user temp folder. Supports `-WhatIf` so you can preview first. |

## Runbooks

- [No internet connection](runbooks/no-internet.md)
- [Printer not printing](runbooks/printer-not-printing.md)
- [Slow PC](runbooks/slow-pc.md)
- [Password reset and account lockout](runbooks/password-reset-and-account-lockout.md)
- [Outlook not syncing](runbooks/outlook-not-syncing.md)

Each runbook follows the same structure: symptoms, questions to ask, checks in order, likely causes, escalation notes, and what to record in the ticket.

## How to run a script

1. Open PowerShell.
2. If script execution is blocked on your own machine, allow it for the current session only:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```

3. Run a script, for example:

   ```powershell
   .\scripts\Get-SystemInfo.ps1
   ```

4. For anything that changes files, preview first:

   ```powershell
   .\scripts\Clear-TempFiles.ps1 -WhatIf
   ```

## Safety notes

- Read a script before running it.
- Prefer read-only checks first; change one thing at a time.
- Never run scripts from the internet on a work machine without approval from your IT team.
- Do not put passwords, keys or personal data in scripts or tickets.
- Record what you tried, so the next person does not repeat it.
