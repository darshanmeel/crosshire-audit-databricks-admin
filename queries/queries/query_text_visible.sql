-- Can we read the query text, or is it hidden?
-- Shows per workspace for how many queries you can read the text.
-- Needs: SELECT on system.query

SELECT workspace_id, COUNT(*) AS queries, COUNT_IF(statement_text IS NOT NULL AND statement_text <> '') AS with_text
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
GROUP BY workspace_id
ORDER BY queries DESC;
