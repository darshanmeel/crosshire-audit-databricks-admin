-- Which jobs failed, and with what code?
-- Lists the jobs that failed in the last 7 days, with the code and the number of failures.
-- Needs: SELECT on system.lakeflow

SELECT r.workspace_id, r.job_id, j.name, r.result_state, r.termination_code, COUNT(DISTINCT r.run_id) AS runs, MAX(r.period_end_time) AS last_time
FROM system.lakeflow.job_run_timeline r
LEFT JOIN (SELECT * FROM system.lakeflow.jobs
           QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1) j
       ON j.workspace_id = r.workspace_id AND j.job_id = r.job_id
WHERE r.period_start_time >= current_date() - INTERVAL 7 DAYS
  AND r.result_state IN ('FAILED', 'ERROR', 'TIMED_OUT')
GROUP BY ALL
ORDER BY runs DESC;
