-- How many files are skipped, and how many are read?
-- Shows for each user how many files the queries skipped and how many they read.
-- Needs: SELECT on system.query

SELECT executed_by, COUNT(*) AS queries, SUM(read_files) AS files_read, SUM(pruned_files) AS files_skipped,
       ROUND(100 * SUM(pruned_files) / NULLIF(SUM(pruned_files) + SUM(read_files), 0), 1) AS percent_skipped
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND statement_type = 'SELECT'
GROUP BY executed_by
ORDER BY files_read DESC;
