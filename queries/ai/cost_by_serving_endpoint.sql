-- How many DBUs did each endpoint use?
-- Shows how many DBUs each model endpoint used in the last 30 days.
-- Needs: SELECT on system.billing

SELECT usage_metadata.endpoint_name AS endpoint, sku_name, ROUND(SUM(usage_quantity), 2) AS dbus
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
  AND usage_unit = 'DBU'
  AND usage_metadata.endpoint_name IS NOT NULL
GROUP BY ALL
ORDER BY dbus DESC;
