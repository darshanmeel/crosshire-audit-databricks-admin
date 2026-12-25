-- When did each warehouse last run a query?
-- Shows when each warehouse last ran a query, within the last 90 days.
-- Needs: SELECT on system.compute, system.query

SELECT w.workspace_id, w.warehouse_name, w.warehouse_size, MAX(q.start_time) AS last_query, COUNT(q.statement_id) AS queries
FROM (SELECT * FROM system.compute.warehouses
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, warehouse_id ORDER BY change_time DESC) = 1) w
LEFT JOIN system.query.history q
       ON q.compute.warehouse_id = w.warehouse_id AND q.workspace_id = w.workspace_id AND q.start_time >= current_date() - INTERVAL 90 DAYS
WHERE w.delete_time IS NULL
GROUP BY ALL
ORDER BY last_query NULLS FIRST;
