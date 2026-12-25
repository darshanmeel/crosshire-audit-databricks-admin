-- Which pipeline updates failed or were retried?
-- Counts the updates of each pipeline in the last 30 days, and how many failed.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, pipeline_id, COUNT(DISTINCT update_id) AS updates,
       COUNT(DISTINCT CASE WHEN trigger_type = 'RETRY_ON_FAILURE' THEN update_id END) AS retried,
       COUNT(DISTINCT CASE WHEN result_state = 'FAILED' THEN update_id END) AS failed, MAX(period_end_time) AS last_update
FROM system.lakeflow.pipeline_update_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
GROUP BY workspace_id, pipeline_id
ORDER BY failed DESC, updates DESC;
