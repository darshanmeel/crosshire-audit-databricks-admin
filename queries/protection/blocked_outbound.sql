-- Which connections from us were blocked?
-- Lists connections from serverless compute to the outside that were blocked in the last 30 days.
-- Needs: SELECT on system.access

SELECT workspace_id, destination_type, destination, access_type, COUNT(*) AS times, MAX(event_time) AS last_time
FROM system.access.outbound_network
WHERE event_time >= current_date() - INTERVAL 30 DAYS
GROUP BY ALL
ORDER BY times DESC;
