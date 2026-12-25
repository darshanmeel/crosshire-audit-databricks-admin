-- How often is each vector search endpoint asked?
-- Counts how often each vector search index was asked, and by how many people.
-- Needs: SELECT on system.access

SELECT COALESCE(request_params['name'], request_params['index_name']) AS index_name, action_name,
       COUNT(*) AS requests, COUNT(DISTINCT user_identity.email) AS users, MAX(event_time) AS last_time
FROM system.access.audit
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND service_name = 'vectorSearch'
  AND action_name IN ('queryVectorIndex', 'queryVectorIndexNextPage', 'queryVectorIndexRouteOptimized',
                      'scanVectorIndex', 'scanVectorIndexRouteOptimized')
GROUP BY ALL
ORDER BY requests DESC;
