# Runbook: No internet connection

Practice runbook for a common helpdesk scenario.

## Symptoms

- Browser shows "No internet" / site can't be reached
- Wi-Fi icon shows disconnected or "No internet, secured"
- One app works (e.g. Teams) but websites do not

## Questions to ask first

1. Is it just this device, or others too?
2. Wi-Fi or cable? When did it last work?
3. Any recent change: new router, VPN, update, moved desk?
4. Exact error message (screenshot if possible)?

## Checks, in order

1. **Physical:** cable seated, Wi-Fi on, aeroplane mode off, correct network selected.
2. **Restart the connection:** disconnect/reconnect Wi-Fi; toggle aeroplane mode.
3. **IP address:** run `ipconfig`. A `169.254.x.x` address means DHCP failed.
4. **Gateway:** `ping <default gateway>`. Fail = local network problem.
5. **Internet by IP:** `ping 1.1.1.1`. Pass here but websites fail = DNS.
6. **DNS:** `nslookup www.microsoft.com`. Fail = check DNS servers / flush with `ipconfig /flushdns`.
7. **VPN/proxy:** disconnect VPN and retest; check browser proxy settings.
8. **Script:** run [`Test-NetworkConnectivity.ps1`](../scripts/Test-NetworkConnectivity.ps1) and paste the output into the ticket.

## Likely causes

- Wrong Wi-Fi network or expired Wi-Fi password
- DHCP failure (169.254 address)
- DNS server unreachable or misconfigured
- VPN client blocking traffic
- Router/ISP outage (if everyone is affected)

## Escalate when

- Multiple users/locations are affected (possible outage)
- Gateway unreachable on a wired connection after cable/port checks
- Suspected hardware fault (adapter missing in Device Manager)

## Record in the ticket

Device, connection type, IP/gateway/DNS, which check failed first, what was tried, and whether other users are affected.
