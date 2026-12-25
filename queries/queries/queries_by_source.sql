-- Who runs queries: jobs, dashboards, notebooks or people?
-- Shows whether queries come from jobs, pipelines, dashboards, notebooks or other tools.
-- Needs: SELECT on system.query

SELECT CASE WHEN query_source.job_info.job_id IS NOT NULL THEN 'job'
            WHEN query_source.pipeline_info.pipeline_id IS NOT NULL THEN 'pipeline'
            WHEN query_source.dashboard_id IS NOT NULL OR query_source.legacy_dashboard_id IS NOT NULL THEN 'dashboard'
            WHEN query_source.genie_space_id IS NOT NULL THEN 'Genie'
            WHEN query_source.alert_id IS NOT NULL THEN 'alert'
            WHEN query_source.notebook_id IS NOT NULL THEN 'notebook'
            WHEN query_source.sql_query_id IS NOT NULL THEN 'SQL editor'
            ELSE 'other' END AS source,
       client_application, COUNT(*) AS queries, COUNT(DISTINCT executed_by) AS users,
       ROUND(SUM(total_duration_ms) / 60000) AS minutes
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
GROUP BY ALL
ORDER BY queries DESC;
