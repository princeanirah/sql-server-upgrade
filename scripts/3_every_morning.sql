-- The morning check, any day of the year. Read-only. An empty result is a good result.
SET NOCOUNT ON;

-- 1. A database with no full backup in the last 24 hours
SELECT d.name AS NoBackupIn24Hours, MAX(b.backup_finish_date) AS LastFull
FROM   sys.databases AS d
LEFT JOIN msdb.dbo.backupset AS b ON b.database_name = d.name AND b.type = 'D'
WHERE  d.name <> 'tempdb' AND d.state = 0
GROUP BY d.name
HAVING ISNULL(MAX(b.backup_finish_date), '19000101') < DATEADD(HOUR, -24, GETDATE());

-- 2. Jobs that failed since yesterday
SELECT j.name AS FailedJob, msdb.dbo.agent_datetime(h.run_date, h.run_time) AS FailedAt, LEFT(h.message, 200) AS Why
FROM   msdb.dbo.sysjobhistory AS h
JOIN   msdb.dbo.sysjobs AS j ON j.job_id = h.job_id
WHERE  h.step_id = 0 AND h.run_status = 0
  AND  msdb.dbo.agent_datetime(h.run_date, h.run_time) > DATEADD(DAY, -1, GETDATE());

-- 3. A database that is not online
SELECT name AS NotOnline, state_desc FROM sys.databases WHERE state <> 0;

-- 4. A drive with less than 15% free
SELECT DISTINCT v.volume_mount_point AS LowOnSpace, CAST(100.0 * v.available_bytes / v.total_bytes AS decimal(5,1)) AS FreePercent
FROM   sys.master_files AS f
CROSS APPLY sys.dm_os_volume_stats(f.database_id, f.file_id) AS v
WHERE  100.0 * v.available_bytes / v.total_bytes < 15;

-- 5. A copy in an availability group that has fallen behind
SELECT ar.replica_server_name AS BehindOn, DB_NAME(s.database_id) AS DatabaseName, s.synchronization_health_desc
FROM   sys.dm_hadr_database_replica_states AS s
JOIN   sys.availability_replicas AS ar ON ar.replica_id = s.replica_id
WHERE  s.synchronization_health <> 2;
