# How the DBAs keep it healthy

An upgrade is one night. The rest of the year decides how it goes.

- [What we check, and when](#what-we-check-and-when)
- [Who does what](#who-does-what)
- [How a younger DBA grows](#how-a-younger-dba-grows)
- [What they report to me](#what-they-report-to-me)

## What we check, and when

| When | What |
| --- | --- |
| **Every morning** | Backups, failed jobs, free space, and whether every copy is up to date. [One script](scripts/3_every_morning.sql) shows all of it. |
| **Every week** | A damage check on every database, and care for the indexes. |
| **Every month** | Patches, on test servers first. We also restore one backup, to know that we can. |
| **Every quarter** | How fast we are growing, who still has access, and which versions are losing support. |
| **On a set date** | We switch to the second server on purpose. Our target is back in 30 minutes, with no more than 15 minutes of work lost. |

A backup nobody has restored is only a hope.

## Who does what

| The work | Who |
| --- | --- |
| **The morning check** | A younger DBA, every day. Anything red gets a ticket and a name. |
| **Patches and test upgrades** | A younger DBA does it. A senior DBA checks it. |
| **Production upgrades** | Two people. One types, and one reads the steps out loud. |
| **The call at 2 a.m.** | We take turns. Nobody is on call alone in their first months. |
| **Go or no** | Me, with the person who owns the application. |

## How a younger DBA grows

1. **Watch.** They sit next to someone who does it, with the written steps open.
2. **Do it on a test server.** They fix the steps if a step is missing.
3. **Do it in production, with someone there.**
4. **Teach the next person.** That is how I know they have it.

Every job has written steps, so it never depends on one person.

## What they report to me

Once a week, on one page:

- What broke, and whether we found it before a user did
- What is running out: space, support dates, certificates
- Restores we tested, and how long they took
- What they need from me

I ask one more question: what did you learn this week?

Back to [the upgrade](README.md).
