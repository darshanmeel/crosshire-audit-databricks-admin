-- When did each warehouse start, stop and scale?
-- Lists when each warehouse started, stopped and changed its number of clusters.
-- Needs: SELECT on system.compute

SELECT event_time, workspace_id, warehouse_id, event_type, cluster_count
FROM system.compute.warehouse_events
WHERE event_time >= current_date() - INTERVAL 7 DAYS
ORDER BY warehouse_id, event_time DESC;
