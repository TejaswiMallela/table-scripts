

-- Query to identify expired statistics details
SELECT 
    DB_NAME() AS DatabaseName,
    t.name AS TableName,
    s.name AS StatisticName,
    STATS_DATE(t.object_id, s.stats_id) AS LastUpdated,
    s.auto_created,
    s.user_created,
    s.no_recompute
FROM 
    sys.stats s
INNER JOIN 
    sys.tables t ON s.object_id = t.object_id
WHERE 
    DATEDIFF(DAY, STATS_DATE(t.object_id, s.stats_id), GETDATE()) > 30 -- Change 30 to the desired number of days to consider as expired
ORDER BY 
    LastUpdated DESC;
