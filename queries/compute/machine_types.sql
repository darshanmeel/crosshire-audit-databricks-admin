-- How many cores and how much memory does each machine type have?
-- Lists the machine types with cores, memory and graphics cards.
-- Needs: SELECT on system.compute

SELECT node_type, core_count, ROUND(memory_mb / 1024, 1) AS memory_gb, gpu_count
FROM system.compute.node_types
ORDER BY gpu_count, core_count, memory_gb;
