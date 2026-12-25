-- What ran on one warehouse, query by query?
-- Lists every query that ran on one warehouse in the last day. Put in the id of the warehouse.
-- Needs: SELECT on system.query

SELECT start_time, end_time, executed_by, statement_type, execution_status, ROUND(total_duration_ms / 1000, 1) AS seconds,
       read_rows, statement_id
FROM system.query.history
WHERE start_time >= current_timestamp() - INTERVAL 1 DAY
  AND compute.warehouse_id = 'my_warehouse_id'
ORDER BY start_time DESC;
