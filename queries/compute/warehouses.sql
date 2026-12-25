-- Which SQL warehouses exist, and what size are they?
-- Lists the SQL warehouses with type, size and the time after which they stop.
-- Needs: SELECT on system.compute

SELECT workspace_id, warehouse_id, warehouse_name, warehouse_type, warehouse_size, min_clusters, max_clusters,
       auto_stop_minutes, warehouse_channel
FROM (SELECT * FROM system.compute.warehouses
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, warehouse_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
ORDER BY warehouse_name;
