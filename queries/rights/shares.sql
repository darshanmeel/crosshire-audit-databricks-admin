-- What do we share outside, and with whom?
-- Lists the shares with their owner, who gets them and how many tables are in them.
-- Needs: Any user; shows only what the user may see

SELECT s.share_name, s.share_owner, r.recipients, COALESCE(t.tables, 0) AS tables
FROM system.information_schema.shares s
LEFT JOIN (SELECT share_name, array_join(collect_set(recipient_name), ', ') AS recipients
           FROM system.information_schema.share_recipient_privileges GROUP BY share_name) r ON r.share_name = s.share_name
LEFT JOIN (SELECT share_name, COUNT(*) AS tables
           FROM system.information_schema.table_share_usage GROUP BY share_name) t ON t.share_name = s.share_name
ORDER BY tables DESC, s.share_name;
