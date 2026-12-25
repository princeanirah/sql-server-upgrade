-- Run it before the upgrade and again after. The two results should match. Read-only.
SET NOCOUNT ON;

-- 1. What lives on the server, outside the databases. This is what people forget.
SELECT 'Databases online' AS WhatWeCount, COUNT(*) AS HowMany FROM sys.databases WHERE state = 0
UNION ALL SELECT 'Logins',          COUNT(*) FROM sys.server_principals WHERE type IN ('S','U','G') AND name NOT LIKE '##%'
UNION ALL SELECT 'Jobs',            COUNT(*) FROM msdb.dbo.sysjobs
UNION ALL SELECT 'Jobs turned on',  COUNT(*) FROM msdb.dbo.sysjobs WHERE enabled = 1
UNION ALL SELECT 'Linked servers',  COUNT(*) FROM sys.servers WHERE is_linked = 1
UNION ALL SELECT 'Alerts',          COUNT(*) FROM msdb.dbo.sysalerts
UNION ALL SELECT 'Mail profiles',   COUNT(*) FROM msdb.dbo.sysmail_profile;

-- 2. Rows in every table of the database you are in. Run this part once in each database.
SELECT DB_NAME() AS DatabaseName, s.name + '.' + t.name AS TableName, SUM(p.rows) AS RowsNow
FROM   sys.tables AS t
JOIN   sys.schemas AS s    ON s.schema_id = t.schema_id
JOIN   sys.partitions AS p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
GROUP BY s.name, t.name
ORDER BY TableName;
