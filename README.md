# Upgrading SQL Server in place

How do you upgrade a database server in one night, and know you can still get back?

I ran 20+ production servers on SQL Server 2012 through 2022, and younger DBAs reported to me. This is how an in-place upgrade goes, and how we split the work.

SQL Server 2016 lost its support on July 14, 2026. If you still have one, this is the year.

## In place, or side by side?

| The way | Pick it when |
| --- | --- |
| **In place**<br>Setup replaces the old version on the same server. | It's a test server, or the business can be without it for a few hours. |
| **Side by side**<br>A new server next to the old one, and you move the databases. | It can't be down for long, Windows is old too, or you want a quick way back. |

In place is less work. Side by side is easier to undo. You also have to move the logins, the jobs and everything else that lives outside the databases.

## The night

<picture>
  <source media="(max-width: 560px), (min-width: 768px) and (max-width: 900px)" srcset="images/the-night-phone.png">
  <img src="images/the-night.png" alt="A sample night. 8:00 back up, 9:00 count, 9:30 upgrade, 11:00 compare, midnight test, 1:00 open. Until 9:30 it is easy to stop. After that, going back means a rebuild.">
</picture>

| When | What happens |
| --- | --- |
| **8:00 p.m.**<br>Back up | Everyone is out and the jobs are stopped. We back up every database, and copy the backups to another server. |
| **9:00 p.m.**<br>Count | We write down what is on the server: databases, logins, jobs, and rows in every table. |
| **9:30 p.m.**<br>Upgrade | Setup starts. From here, the old version is gone. |
| **11:00 p.m.**<br>Compare | We count again. Every number has to match. Then the newest patch goes on. |
| **Midnight**<br>Test | The people who own the application sign in and do real work. |
| **1:00 a.m.**<br>Open | They say yes, we back up every database again, and we open the doors. |

This is a sample night. The times change with the size of your databases.

## The way back

**Before 9:30, it's easy.** We stop, and pick another night.

**After that, it's a rebuild.** We install the old version again and restore the 8:00 backups. An upgraded database won't open on an older version. So we restore those backups on another server the week before, and time it. That tells us the last minute we can still say no.

## If you want the detail

| Page | The question it answers |
|---|---|
| [Before and after](before-and-after.md) | What do we check two weeks before, and what do we leave alone that night? |
| [How the DBAs keep it healthy](how-the-dbas-keep-it-healthy.md) | Who does what the rest of the year? |
| [Scripts](scripts) | Is it ready, does everything match, and is it healthy this morning? |
| [The three printed pages](sql-server-upgrade.pdf) (PDF) | Best on a computer, or on paper |

The times are a sample. No employer is named, and nothing here comes from one.

## Who did what

I decide what gets built, I test it, and I stand behind it. AI tools like Claude help me draft scripts and documents. The decisions and the troubleshooting are mine.

Prince Anirah
