-- How many DBUs did each notebook use per day?
-- Shows the DBUs of each notebook per day.
-- Needs: SELECT on system.billing

SELECT usage_date, workspace_id, usage_metadata.notebook_path AS notebook, identity_metadata.run_as AS user_name, ROUND(SUM(usage_quantity), 2) AS dbus
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 14 DAYS
  AND usage_unit = 'DBU'
  AND usage_metadata.notebook_id IS NOT NULL
GROUP BY ALL
ORDER BY usage_date DESC, dbus DESC;
