-- What did we spend per day, at list price?
-- Shows the cost per day and SKU at list price.
-- Needs: SELECT on system.billing

SELECT u.usage_date, u.sku_name, u.usage_unit, ROUND(SUM(u.usage_quantity), 2) AS quantity,
       ROUND(SUM(u.usage_quantity * p.pricing.default), 2) AS list_cost, MAX(p.currency_code) AS currency,
       COUNT_IF(p.sku_name IS NULL) AS without_price
FROM system.billing.usage u
LEFT JOIN system.billing.list_prices p
       ON p.sku_name = u.sku_name AND p.cloud = u.cloud AND p.usage_unit = u.usage_unit
      AND u.usage_end_time >= p.price_start_time AND (p.price_end_time IS NULL OR u.usage_end_time < p.price_end_time)
WHERE u.usage_date >= current_date() - INTERVAL 30 DAYS
GROUP BY ALL
ORDER BY u.usage_date DESC, list_cost DESC;
