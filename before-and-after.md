# Before and after

- [Can this server go in place?](#can-this-server-go-in-place)
- [Two weeks before](#two-weeks-before)
- [The week after](#the-week-after)
- [If there is more than one copy](#if-there-is-more-than-one-copy)

## Can this server go in place?

| Going to | You can come from |
| --- | --- |
| **SQL Server 2022**<br>Windows Server 2016 or newer | 2012 SP4, 2014 SP3, 2016 SP3, 2017 or 2019 |
| **SQL Server 2025**<br>Windows Server 2019 or newer | 2014 SP3, 2016 SP3, 2017, 2019 or 2022 |

The service pack counts. A 2016 server without SP3 gets SP3 first.

## Two weeks before

1. Run [the first script](scripts/1_is_it_ready.sql). It shows the version, the last backup, the last damage check and the free space.
2. Check every database for damage with `DBCC CHECKDB`. Fix what it finds before the upgrade, not after.
3. Restore last night's backups on another server, and time it.
4. Upgrade a copy first, and have the application owner test on it.
5. Ask the vendor, in writing, if their application supports the new version.
6. Make sure the SQL Server Agent account is a sysadmin. Setup stops if it isn't.
7. Restart Windows if it is waiting for a restart. Setup won't run until you do.
8. Agree on the night, the people, and who says go or no.

## The week after

**We leave the compatibility level alone that night.** The databases keep behaving the way they did on the old version. After a normal week, we raise it one database at a time. If something gets slow, we put it back.

Microsoft suggests turning on Query Store before you raise it, so you can compare the same query before and after.

We also watch three things: the overnight jobs, the slowest queries, and how long the backups take.

## If there is more than one copy

With an availability group, the live copy goes last:

1. Practice switching over, back up everything, and check for damage.
2. Upgrade the copy that is farthest away.
3. Upgrade the copy next to the live one.
4. Switch over to it. People are now working on the new version.
5. Upgrade the old live server.

Finish it in one go. Two versions side by side is for hours, not weeks. Once people work on the new version, the older copies stop getting changes until they are upgraded too.

## Where the rules come from

- [What can go to 2022](https://learn.microsoft.com/en-us/sql/database-engine/install-windows/supported-version-and-edition-upgrades-2022)
- [What can go to 2025](https://learn.microsoft.com/en-us/sql/database-engine/install-windows/supported-version-and-edition-upgrades-2025)
- [Choosing how to upgrade](https://learn.microsoft.com/en-us/sql/database-engine/install-windows/choose-a-database-engine-upgrade-method)
- [Raising the compatibility level](https://learn.microsoft.com/en-us/sql/database-engine/install-windows/change-the-database-compatibility-mode-and-use-the-query-store)
- [Upgrading an availability group](https://learn.microsoft.com/en-us/sql/database-engine/availability-groups/windows/upgrading-always-on-availability-group-replica-instances)
- [SQL Server 2016 support dates](https://learn.microsoft.com/en-us/lifecycle/products/sql-server-2016)

Read December 25, 2026. Check them again before your own upgrade.

Back to [the upgrade](README.md).
