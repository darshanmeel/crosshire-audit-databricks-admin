-- Where does each user's query time go: wait, compile, run?
-- Shows for each user where the time of the queries goes: waiting, preparing, running, sending.
-- Needs: SELECT on system.query

SELECT executed_by, COUNT(*) AS queries,
       ROUND(SUM(waiting_for_compute_duration_ms + waiting_at_capacity_duration_ms) / 1000) AS waiting_s,
       ROUND(SUM(compilation_duration_ms) / 1000) AS preparing_s,
       ROUND(SUM(execution_duration_ms) / 1000) AS running_s,
       ROUND(SUM(result_fetch_duration_ms) / 1000) AS sending_s
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
GROUP BY executed_by
ORDER BY running_s DESC;
