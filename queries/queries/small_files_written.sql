-- Which queries write many small files or move a lot of data?
-- Lists queries that wrote many small files, or moved a lot of data between machines.
-- Needs: SELECT on system.query

SELECT statement_id, executed_by, start_time, statement_type, ROUND(shuffle_read_bytes / POWER(1024, 3), 2) AS moved_gb,
       written_files, ROUND(written_bytes / NULLIF(written_files, 0) / POWER(1024, 2), 1) AS mb_per_file
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND (written_files >= 100 OR shuffle_read_bytes > 10 * POWER(1024, 3))
ORDER BY written_files DESC, moved_gb DESC
LIMIT 100;
