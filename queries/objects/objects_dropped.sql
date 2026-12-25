-- What was deleted, by whom, and when?
-- Lists what was deleted in the last 30 days, and by whom.
-- Needs: SELECT on system.access

SELECT event_time, user_identity.email AS deleted_by, action_name,
       COALESCE(request_params['full_name_arg'], request_params['name_arg'], request_params['name'],
                request_params['job_id'], request_params['cluster_id']) AS object_name
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND action_name IN ('deleteCatalog', 'deleteSchema', 'deleteTable', 'deleteVolume', 'deleteFunction',
                      'deleteJob', 'deleteWarehouse', 'permanentDelete')
  AND response.status_code = 200
ORDER BY event_time DESC;
