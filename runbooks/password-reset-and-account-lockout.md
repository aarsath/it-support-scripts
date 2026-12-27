# Runbook: Password reset and account lockout

Practice runbook for a common helpdesk scenario. Follow your organisation's identity-verification policy - never reset a password on trust alone.

## Symptoms

- "Your account has been locked" / password expired / forgotten password
- MFA prompt loop or new phone for authenticator app

## Verify identity first

1. Use the approved method: manager confirmation, employee ID, callback to a known number, or in-person ID check.
2. Never ask for the user's current password. Never record passwords in tickets.
3. Be alert to social engineering: urgency, secrecy, or a caller who cannot answer basic checks.

## Checks, in order

1. **Caps Lock / keyboard layout** and correct username (email vs domain login).
2. **Self-service reset** (e.g. Microsoft SSPR) if enrolled - guide the user, do not do it for them.
3. **Lockout source:** if it keeps locking, check for old passwords saved on phone, tablet, mapped drives, or scheduled tasks.
4. **Account state:** disabled, expired, or password expired in the directory (admin tools, if authorised).
5. **Reset + unlock** only after verification; force change at next sign-in; share the temporary password by an approved channel.
6. **MFA:** re-register authenticator only after verification; revoke old sessions if compromise is suspected.
7. **Test together:** user signs in and confirms access to email/apps before closing.

## Likely causes

- Forgotten/expired password, Caps Lock
- Old credentials on another device repeatedly locking the account
- New phone without authenticator transfer

## Escalate when

- Suspected compromise (unknown sign-ins, MFA prompts the user did not start)
- Privileged/admin account, or verification cannot be completed
- Repeated lockouts with no clear source

## Record in the ticket

Verification method used (not secrets), actions taken, lockout source if found, and confirmation the user can sign in.
