-- Who uses the AI gateway, and how fast is it?
-- Shows who uses the AI gateway, with which model, and how long the answers take.
-- Needs: SELECT on system.ai_gateway

SELECT requester, endpoint_name, destination_model AS model, COUNT(*) AS requests, SUM(total_tokens) AS tokens,
       ROUND(AVG(latency_ms)) AS average_ms, ROUND(AVG(time_to_first_byte_ms)) AS first_word_ms, COUNT_IF(status_code >= 400) AS errors
FROM system.ai_gateway.usage
WHERE event_time >= current_date() - INTERVAL 14 DAYS
GROUP BY ALL
ORDER BY tokens DESC;
