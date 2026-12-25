-- Which warehouses have auto-stop off, or a very long wait?
-- Lists the warehouses that never stop by themselves, or only after more than 30 minutes.
-- Needs: SELECT on system.compute

SELECT workspace_id, warehouse_name, warehouse_type, warehouse_size, auto_stop_minutes
FROM (SELECT * FROM system.compute.warehouses
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, warehouse_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
  AND (COALESCE(auto_stop_minutes, 0) = 0 OR auto_stop_minutes > 30)
ORDER BY auto_stop_minutes;
