# Runbook: Printer not printing

Practice runbook for a common helpdesk scenario.

## Symptoms

- Job stuck in queue, printer shows Offline / Error / Paused
- Prints blank pages, garbled text, or the wrong document
- Printer missing from the list

## Questions to ask first

1. Which printer (name/location)? Just you or everyone?
2. Error message on the PC and on the printer display?
3. Paper, toner/ink, jam lights?
4. Did it work before? Any recent move or network change?

## Checks, in order

1. **Printer itself:** powered on, paper loaded, no jam, toner/ink OK, display error noted.
2. **Correct printer selected** as default; not printing to PDF/XPS by mistake.
3. **Queue:** open the print queue, cancel stuck jobs, check "Use Printer Offline" and "Pause Printing" are off.
4. **Test page** from printer properties - separates printer fault from app/document fault.
5. **Connection:** USB cable reseated, or for network printers `ping <printer IP>`.
6. **Print Spooler service:** restart it (`services.msc` > Print Spooler) after clearing the queue.
7. **Driver:** remove and re-add the printer; install the vendor driver if the generic one misbehaves.
8. **Another user/device:** if others print fine, the fault is this PC/profile.

## Likely causes

- Stuck job blocking the queue
- Printer offline/paused, paper or toner out
- Printer IP changed (DHCP) so the PC points at the old address
- Corrupt driver or stopped spooler

## Escalate when

- Hardware error codes, repeated jams, or print quality faults
- Everyone is affected and the printer does not respond on the network
- Driver/deployment is managed centrally (print server policy)

## Record in the ticket

Printer name/IP, error messages, queue state, test-page result, and whether other users are affected.
