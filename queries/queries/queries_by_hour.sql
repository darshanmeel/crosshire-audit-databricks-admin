-- At what time of day do queries run?
-- Shows how many queries run in each hour of the day, per warehouse.
-- Needs: SELECT on system.query

SELECT compute.warehouse_id AS warehouse_id, hour(start_time) AS hour_of_day, COUNT(*) AS queries,
       ROUND(AVG(total_duration_ms) / 1000, 1) AS average_s
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 14 DAYS
  AND compute.warehouse_id IS NOT NULL
GROUP BY ALL
ORDER BY warehouse_id, hour_of_day;
