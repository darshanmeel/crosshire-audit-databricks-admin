-- Which tags are on our usage?
-- Shows the DBUs of the last 30 days per tag.
-- Needs: SELECT on system.billing

SELECT tag_name, tag_value, ROUND(SUM(usage_quantity), 2) AS dbus
FROM system.billing.usage
LATERAL VIEW explode(custom_tags) t AS tag_name, tag_value
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
  AND usage_unit = 'DBU'
GROUP BY tag_name, tag_value
ORDER BY dbus DESC;
