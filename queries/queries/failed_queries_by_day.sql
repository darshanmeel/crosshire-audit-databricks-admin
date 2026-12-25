-- Which queries failed, and with what error?
-- Lists the failed queries of the last 7 days with the error.
-- Needs: SELECT on system.query

SELECT start_time, executed_by, compute.warehouse_id AS warehouse_id, statement_type, LEFT(error_message, 200) AS error
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND execution_status = 'FAILED'
ORDER BY start_time DESC;
