# Runbook: Outlook not syncing

Practice runbook for a common helpdesk scenario.

## Symptoms

- New mail not arriving, mail stuck in Outbox, "Disconnected" / "Working Offline"
- Calendar invites not updating, repeated password prompts

## Questions to ask first

1. Desktop Outlook, web (Outlook on the web), or phone?
2. Can they send? Receive? Both broken?
3. Error message at the bottom of Outlook?
4. Recent password change or new device?

## Checks, in order

1. **Webmail test:** sign in to Outlook on the web. If mail is there, the mailbox is fine and the client is the problem.
2. **Internet:** confirm general connectivity first (see [no-internet runbook](no-internet.md)).
3. **Work Offline:** Send/Receive tab - make sure "Work Offline" is off.
4. **Outbox:** a large/stuck message can block everything; move it to Drafts and resend smaller.
5. **Credentials:** after a password change, update saved credentials (Credential Manager) and complete MFA prompts.
6. **Mailbox size:** check quota in webmail; a full mailbox stops receiving.
7. **Safe mode / add-ins:** start Outlook with `outlook.exe /safe`; disable suspect add-ins.
8. **New profile:** create a fresh Outlook profile as a test before deleting anything (keep the old profile until confirmed).
9. **Phone:** remove and re-add the account only after confirming mail is safe in webmail.

## Likely causes

- Work Offline enabled, stuck Outbox message
- Expired password / stale saved credentials / MFA not completed
- Full mailbox, corrupt OST/profile, faulty add-in
- Service outage (check Microsoft 365 service health if many users)

## Escalate when

- Mail missing in webmail too, or many users affected (possible outage)
- Mail flow rules, shared mailbox permissions, or licence issues
- Suspected phishing/compromise in the mailbox

## Record in the ticket

Client type, webmail result, exact status/error, mailbox size, and what fixed or did not fix it.
