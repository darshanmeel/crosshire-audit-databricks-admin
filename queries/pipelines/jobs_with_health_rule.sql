-- How many jobs have a health rule?
-- Counts per workspace how many jobs have a health rule.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, COUNT(*) AS jobs, COUNT_IF(size(health_rules) > 0) AS with_rule
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
GROUP BY workspace_id
ORDER BY jobs DESC;
