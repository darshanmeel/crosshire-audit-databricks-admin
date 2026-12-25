-- Who was active, and when were they last seen?
-- Lists everybody who did something in the last 90 days, with the last day.
-- Needs: SELECT on system.access

SELECT user_identity.email AS user_name, MAX(event_date) AS last_seen,
       COUNT(DISTINCT event_date) AS active_days, COUNT(DISTINCT workspace_id) AS workspaces
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 90 DAYS
  AND user_identity.email IS NOT NULL
GROUP BY user_identity.email
ORDER BY last_seen DESC, active_days DESC;
