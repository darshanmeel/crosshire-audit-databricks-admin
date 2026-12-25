-- Which instance pools exist, and how many machines do they keep ready?
-- Lists the pools and how many machines each one keeps ready.
-- Needs: SELECT on system.compute

SELECT workspace_id, instance_pool_id, instance_pool_name, node_type, min_idle_instances, max_capacity,
       idle_instance_autotermination_minutes AS idle_minutes
FROM (SELECT * FROM system.compute.instance_pools
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, instance_pool_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
ORDER BY min_idle_instances DESC, instance_pool_name;
