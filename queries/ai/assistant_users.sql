-- How many people use the Databricks assistant per month?
-- Shows how many people use the Databricks assistant per month, and how often.
-- Needs: SELECT on system.access

SELECT date_trunc('MONTH', event_time) AS month, COUNT(DISTINCT initiated_by) AS people, COUNT(*) AS messages,
       ROUND(COUNT(*) / COUNT(DISTINCT initiated_by), 1) AS messages_per_person
FROM system.access.assistant_events
GROUP BY date_trunc('MONTH', event_time)
ORDER BY month DESC;
