-- Who changed admin rights or permissions?
-- Lists changes of admins, groups and permissions in the last 30 days.
-- Needs: SELECT on system.access

SELECT event_time, user_identity.email AS changed_by, service_name, action_name, workspace_id, request_params
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND action_name IN ('setAdmin', 'removeAdmin', 'setAccountAdmin', 'removeAccountAdmin', 'changeAccountOwner',
                      'addPrincipalToGroup', 'addPrincipalsToGroup', 'removePrincipalFromGroup', 'removePrincipalsFromGroup',
                      'updatePermissions', 'updateSharePermissions')
  AND response.status_code = 200
ORDER BY event_time DESC;
