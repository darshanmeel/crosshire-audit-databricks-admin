-- Which runs took the longest?
-- Lists the 100 longest job runs of the last 7 days.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, run_id, MAX(run_name) AS run_name, MIN(period_start_time) AS started,
       timestampdiff(MINUTE, MIN(period_start_time), MAX(period_end_time)) AS minutes,
       MAX(result_state) AS result
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 7 DAYS
GROUP BY workspace_id, job_id, run_id
ORDER BY minutes DESC
LIMIT 100;
