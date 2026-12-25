-- When do queries wait, and on which warehouse?
-- Shows in which hours queries wait, per warehouse.
-- Needs: SELECT on system.query

SELECT compute.warehouse_id AS warehouse_id, date_trunc('HOUR', start_time) AS hour, COUNT(*) AS queries,
       ROUND(SUM(waiting_for_compute_duration_ms) / 1000) AS for_start_s,
       ROUND(SUM(waiting_at_capacity_duration_ms) / 1000) AS for_a_free_place_s
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND compute.warehouse_id IS NOT NULL
GROUP BY ALL
HAVING SUM(waiting_for_compute_duration_ms) + SUM(waiting_at_capacity_duration_ms) > 0
ORDER BY for_a_free_place_s DESC, for_start_s DESC;
