-- Who signs in from where, and which sign-ins fail?
-- Counts the sign-ins of the last 30 days per person and address, and how many failed.
-- Needs: SELECT on system.access

SELECT COALESCE(user_identity.email, user_identity.subject_name) AS user_name, source_ip_address, action_name,
       COUNT(*) AS sign_ins, COUNT_IF(response.status_code <> 200) AS failed, MAX(event_time) AS last_try
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND service_name = 'accounts'
  AND action_name IN ('login', 'samlLogin', 'oidcBrowserLogin', 'tokenLogin', 'oidcTokenAuthorization')
GROUP BY ALL
ORDER BY failed DESC, sign_ins DESC;
