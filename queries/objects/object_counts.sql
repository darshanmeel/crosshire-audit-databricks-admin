-- How many jobs, pipelines, clusters and tables do we have?
-- Counts jobs, pipelines, clusters, warehouses, endpoints, tables and functions.
-- Needs: SELECT on system.compute, system.lakeflow, system.serving

SELECT 'jobs' AS kind, COUNT(*) AS objects
FROM (SELECT delete_time FROM system.lakeflow.jobs QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
UNION ALL
SELECT 'pipelines', COUNT(*)
FROM (SELECT delete_time FROM system.lakeflow.pipelines QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, pipeline_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
UNION ALL
SELECT 'clusters', COUNT(*)
FROM (SELECT delete_time FROM system.compute.clusters QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, cluster_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
UNION ALL
SELECT 'warehouses', COUNT(*)
FROM (SELECT delete_time FROM system.compute.warehouses QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, warehouse_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
UNION ALL
SELECT 'serving endpoints', COUNT(DISTINCT endpoint_id) FROM system.serving.served_entities WHERE endpoint_delete_time IS NULL
UNION ALL
SELECT 'tables and views', COUNT(*) FROM system.information_schema.tables WHERE table_schema <> 'information_schema' AND table_catalog NOT IN ('system', 'samples')
UNION ALL
SELECT 'functions', COUNT(*) FROM system.information_schema.routines WHERE routine_schema <> 'information_schema' AND routine_catalog NOT IN ('system', 'samples')
ORDER BY objects DESC;
