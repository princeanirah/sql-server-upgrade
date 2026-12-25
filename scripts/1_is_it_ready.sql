-- Is this server ready to upgrade in place? Read-only. Run it two weeks before, and again that night.
SET NOCOUNT ON;

-- 1. What we have. Check the version against Microsoft's list before anything else.
SELECT SERVERPROPERTY('MachineName')            AS ServerName,
       SERVERPROPERTY('ProductVersion')         AS VersionNow,
       SERVERPROPERTY('ProductLevel')           AS ServicePack,
       SERVERPROPERTY('ProductUpdateLevel')     AS CumulativeUpdate,
       SERVERPROPERTY('Edition')                AS EditionNow,
       SERVERPROPERTY('IsClustered')            AS OnACluster,
       SERVERPROPERTY('IsHadrEnabled')          AS UsesAvailabilityGroups;

-- 2. Every database: is it online, when was the last backup, and when was it last checked for damage?
SELECT d.name, d.state_desc, d.recovery_model_desc, d.compatibility_level,
       CAST(f.GB AS decimal(10,1))              AS SizeGB,
       b.LastFull,
       DATEDIFF(HOUR, b.LastFull, GETDATE())    AS HoursSinceBackup,
       DATABASEPROPERTYEX(d.name, 'LastGoodCheckDbTime') AS LastGoodCheck
FROM   sys.databases AS d
CROSS APPLY (SELECT SUM(CAST(size AS bigint)) * 8 / 1024.0 / 1024 AS GB
             FROM sys.master_files WHERE database_id = d.database_id) AS f
OUTER APPLY (SELECT MAX(backup_finish_date) AS LastFull
             FROM msdb.dbo.backupset WHERE database_name = d.name AND type = 'D') AS b
WHERE  d.name <> 'tempdb'
ORDER BY f.GB DESC;

-- 3. Room to work. Setup needs space, and so does the backup you take first.
SELECT DISTINCT v.volume_mount_point AS Drive,
       CAST(v.available_bytes / 1073741824.0 AS decimal(10,1)) AS FreeGB,
       CAST(100.0 * v.available_bytes / v.total_bytes AS decimal(5,1)) AS FreePercent
FROM   sys.master_files AS f
CROSS APPLY sys.dm_os_volume_stats(f.database_id, f.file_id) AS v;

-- 4. The Agent's own account has to be a sysadmin, or Setup stops.
SELECT s.servicename, s.service_account, s.status_desc,
       IS_SRVROLEMEMBER('sysadmin', s.service_account) AS IsSysadmin
FROM   sys.dm_server_services AS s;
