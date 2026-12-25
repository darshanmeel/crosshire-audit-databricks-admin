-- How did the settings of each warehouse change?
-- Shows how the settings of each warehouse changed, with the value before.
-- Needs: SELECT on system.compute

SELECT change_time, workspace_id, warehouse_name, warehouse_size, max_clusters, auto_stop_minutes,
       LAG(warehouse_size) OVER w AS size_before, LAG(max_clusters) OVER w AS max_clusters_before,
       LAG(auto_stop_minutes) OVER w AS auto_stop_before
FROM system.compute.warehouses
WINDOW w AS (PARTITION BY workspace_id, warehouse_id ORDER BY change_time)
ORDER BY change_time DESC;
