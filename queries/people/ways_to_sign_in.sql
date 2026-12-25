-- How do people sign in: SSO, password or token?
-- Shows how many people use each way to sign in.
-- Needs: SELECT on system.access

SELECT action_name AS way, COUNT(DISTINCT COALESCE(user_identity.email, user_identity.subject_name)) AS users,
       COUNT(*) AS sign_ins, MAX(event_time) AS last_time
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND service_name = 'accounts'
  AND action_name IN ('login', 'samlLogin', 'oidcBrowserLogin', 'tokenLogin', 'oidcTokenAuthorization')
  AND response.status_code = 200
GROUP BY action_name
ORDER BY users DESC;
