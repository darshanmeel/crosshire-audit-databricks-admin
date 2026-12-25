-- How busy were the CPU and memory of each cluster?
-- Shows how busy processor and memory of each cluster were in the last 7 days.
-- Needs: SELECT on system.compute

SELECT workspace_id, cluster_id, driver, node_type,
       ROUND(AVG(cpu_user_percent + cpu_system_percent), 1) AS cpu_average, ROUND(MAX(cpu_user_percent + cpu_system_percent), 1) AS cpu_peak,
       ROUND(AVG(mem_used_percent), 1) AS memory_average, ROUND(MAX(mem_used_percent), 1) AS memory_peak
FROM system.compute.node_timeline
WHERE start_time >= current_date() - INTERVAL 7 DAYS
GROUP BY ALL
ORDER BY cpu_average;
