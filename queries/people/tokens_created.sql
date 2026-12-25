-- Who created an access token, and when?
-- Lists the access tokens that were created in the last 90 days, with the creator and the end date.
-- Needs: SELECT on system.access

SELECT event_time AS created_at, user_identity.email AS created_by, workspace_id,
       request_params['tokenId'] AS token_id, request_params['tokenExpirationTime'] AS ends_on
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 90 DAYS
  AND service_name = 'accounts'
  AND action_name = 'generateDbToken'
  AND response.status_code = 200
ORDER BY created_at DESC;
