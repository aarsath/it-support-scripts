# Runbook: Slow PC

Practice runbook for a common helpdesk scenario.

## Symptoms

- Long boot/sign-in, apps freeze, fan loud, "not responding"
- Slow only in one app, or slow everywhere

## Questions to ask first

1. When did it start? Sudden or gradual?
2. Slow everywhere or one app/website?
3. Any new software, update, or error messages?
4. When was it last restarted (not just shut down / slept)?

## Checks, in order

1. **Restart properly** and retest - clears stuck processes and pending updates.
2. **Task Manager:** sort by CPU, Memory, Disk. Note the top process.
3. **Disk space:** run [`Get-DiskSpaceReport.ps1`](../scripts/Get-DiskSpaceReport.ps1). Under ~10-15% free on C: causes slowdowns.
4. **Uptime/RAM:** run [`Get-SystemInfo.ps1`](../scripts/Get-SystemInfo.ps1); weeks of uptime or RAM near full are clues.
5. **Startup apps:** Task Manager > Startup apps; disable non-essential items (with user agreement).
6. **Windows Update:** check for pending/failed updates and a pending restart.
7. **Temp files:** preview with [`Clear-TempFiles.ps1 -WhatIf`](../scripts/Clear-TempFiles.ps1), then run if appropriate.
8. **Event log:** run [`Get-RecentEventErrors.ps1`](../scripts/Get-RecentEventErrors.ps1) for disk/app errors.
9. **Malware scan:** run the organisation's approved antivirus scan.
10. **Browser:** too many tabs/extensions; test in a private window.

## Likely causes

- Nearly-full disk, low RAM, too many startup apps
- Pending Windows Update / driver issue
- Failing HDD/SSD, overheating, malware
- One heavy app (sync client, antivirus scan) using CPU/disk

## Escalate when

- Disk errors in Event Viewer, clicking noises, SMART warnings
- Blue screens, repeated crashes, or suspected malware
- Hardware upgrade/replacement may be needed

## Record in the ticket

Device specs, uptime, free disk, top processes, what was tried, and whether the restart helped.
