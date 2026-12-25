-- Which connections to us were blocked?
-- Lists connections to Databricks that a network policy blocked in the last 30 days.
-- Needs: SELECT on system.access

SELECT source.ip AS address, authenticated_as AS user_name, policy_outcome, rule_label, COUNT(*) AS times, MAX(event_time) AS last_time
FROM system.access.inbound_network
WHERE event_time >= current_date() - INTERVAL 30 DAYS
GROUP BY ALL
ORDER BY times DESC;
