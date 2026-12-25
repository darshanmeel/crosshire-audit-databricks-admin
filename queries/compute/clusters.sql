-- Which clusters exist, and how is each one set up?
-- Lists the clusters with size, runtime and the time after which they stop.
-- Needs: SELECT on system.compute

SELECT workspace_id, cluster_id, cluster_name, owned_by, driver_node_type, worker_node_type, worker_count,
       min_autoscale_workers AS min_workers, max_autoscale_workers AS max_workers,
       auto_termination_minutes AS stops_after_minutes, dbr_version, data_security_mode
FROM (SELECT * FROM system.compute.clusters
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, cluster_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
  AND cluster_source IN ('UI', 'API')
ORDER BY cluster_name;
