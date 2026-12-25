-- How many DBUs did each job use per day?
-- Shows the DBUs of each job per day.
-- Needs: SELECT on system.billing

SELECT usage_date, workspace_id, usage_metadata.job_id AS job_id, MAX(usage_metadata.job_name) AS job_name, ROUND(SUM(usage_quantity), 2) AS dbus
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 14 DAYS
  AND usage_unit = 'DBU'
  AND usage_metadata.job_id IS NOT NULL
GROUP BY usage_date, workspace_id, usage_metadata.job_id
ORDER BY usage_date DESC, dbus DESC;
