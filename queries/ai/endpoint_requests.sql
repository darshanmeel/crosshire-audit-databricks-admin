-- How many requests and errors per endpoint and day?
-- Shows requests, errors and tokens per endpoint and day.
-- Needs: SELECT on system.serving

SELECT date(u.request_time) AS day, e.endpoint_name, COUNT(*) AS requests, COUNT_IF(u.status_code >= 400) AS errors,
       SUM(u.input_token_count) AS tokens_in, SUM(u.output_token_count) AS tokens_out
FROM system.serving.endpoint_usage u
LEFT JOIN (SELECT DISTINCT served_entity_id, endpoint_name FROM system.serving.served_entities) e ON e.served_entity_id = u.served_entity_id
WHERE u.request_time >= current_date() - INTERVAL 14 DAYS
GROUP BY ALL
ORDER BY day DESC, requests DESC;
