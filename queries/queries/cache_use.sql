-- How often does the cache help?
-- Shows per warehouse and day how many answers came from the cache.
-- Needs: SELECT on system.query

SELECT compute.warehouse_id AS warehouse_id, date(start_time) AS day, COUNT(*) AS queries,
       COUNT_IF(from_result_cache) AS from_cache, ROUND(AVG(read_io_cache_percent), 1) AS data_from_disk_cache
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 14 DAYS
  AND compute.warehouse_id IS NOT NULL
GROUP BY ALL
ORDER BY day DESC, queries DESC;
