-- Which jobs wait in the queue before they start?
-- Shows how long the runs of each job waited in the queue before they could start.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, COUNT(DISTINCT run_id) AS runs, ROUND(AVG(queue_duration_seconds)) AS average_s, MAX(queue_duration_seconds) AS longest_s
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
  AND result_state IS NOT NULL
  AND queue_duration_seconds > 0
GROUP BY workspace_id, job_id
ORDER BY longest_s DESC;
