-- How many DBUs did each warehouse and cluster use per day?
-- Shows the DBUs of each warehouse and cluster per day.
-- Needs: SELECT on system.billing

SELECT usage_date, workspace_id, usage_metadata.warehouse_id AS warehouse_id, usage_metadata.cluster_id AS cluster_id,
       ROUND(SUM(usage_quantity), 2) AS dbus
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 14 DAYS
  AND usage_unit = 'DBU'
  AND (usage_metadata.warehouse_id IS NOT NULL OR usage_metadata.cluster_id IS NOT NULL)
GROUP BY ALL
ORDER BY usage_date DESC, dbus DESC;
