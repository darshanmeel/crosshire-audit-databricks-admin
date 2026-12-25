-- Who starts work that runs as somebody else?
-- Lists actions where the person who started the work is not the one it ran as.
-- Needs: SELECT on system.access

SELECT identity_metadata.run_by AS started_by, identity_metadata.run_as AS ran_as, service_name, action_name,
       COUNT(*) AS times, MAX(event_time) AS last_time
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND identity_metadata.run_by <> identity_metadata.run_as
GROUP BY ALL
ORDER BY times DESC;
