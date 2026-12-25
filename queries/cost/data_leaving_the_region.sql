-- How much data leaves the region or the cloud?
-- Shows how much data left the region or the cloud in the last 30 days.
-- Needs: SELECT on system.billing

SELECT workspace_id, sku_name, usage_metadata.source_region AS from_region, usage_metadata.destination_region AS to_region,
       usage_unit, ROUND(SUM(usage_quantity), 2) AS quantity
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
  AND usage_type IN ('NETWORK_BYTE', 'NETWORK_HOUR')
GROUP BY ALL
ORDER BY quantity DESC;
