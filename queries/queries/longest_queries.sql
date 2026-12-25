-- Which single queries ran the longest?
-- Lists the 100 longest queries of the last 7 days.
-- Needs: SELECT on system.query

SELECT statement_id, executed_by, compute.warehouse_id AS warehouse_id, start_time, ROUND(total_duration_ms / 1000) AS seconds,
       ROUND((waiting_for_compute_duration_ms + waiting_at_capacity_duration_ms) / 1000) AS waited_s, LEFT(statement_text, 100) AS query_start
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
ORDER BY total_duration_ms DESC
LIMIT 100;
