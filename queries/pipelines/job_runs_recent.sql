-- What ran last night, and how did it end?
-- Lists the job runs of the last 24 hours with result and duration.
-- Needs: SELECT on system.lakeflow

SELECT r.workspace_id, r.job_id, j.name, r.run_id, MIN(r.period_start_time) AS started, MAX(r.period_end_time) AS ended,
       MAX(r.result_state) AS result, MAX(r.termination_code) AS code
FROM system.lakeflow.job_run_timeline r
LEFT JOIN (SELECT * FROM system.lakeflow.jobs
           QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1) j
       ON j.workspace_id = r.workspace_id AND j.job_id = r.job_id
WHERE r.period_start_time >= current_timestamp() - INTERVAL 24 HOURS
GROUP BY r.workspace_id, r.job_id, j.name, r.run_id
ORDER BY started DESC;
