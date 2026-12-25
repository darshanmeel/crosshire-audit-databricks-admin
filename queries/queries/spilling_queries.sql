-- Which users' queries run out of memory and write to disk?
-- Lists queries that did not fit into memory and wrote to disk.
-- Needs: SELECT on system.query

SELECT statement_id, executed_by, compute.warehouse_id AS warehouse_id, start_time, ROUND(total_duration_ms / 1000) AS seconds,
       ROUND(spilled_local_bytes / POWER(1024, 3), 2) AS spilled_gb
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND spilled_local_bytes > 0
ORDER BY spilled_local_bytes DESC
LIMIT 100;
