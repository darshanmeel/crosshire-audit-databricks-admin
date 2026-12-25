-- What did we spend per month?
-- Shows the cost per month at list price.
-- Needs: SELECT on system.billing

SELECT date_trunc('MONTH', u.usage_date) AS month, ROUND(SUM(u.usage_quantity * p.pricing.default), 2) AS list_cost, MAX(p.currency_code) AS currency
FROM system.billing.usage u
LEFT JOIN system.billing.list_prices p
       ON p.sku_name = u.sku_name AND p.cloud = u.cloud AND p.usage_unit = u.usage_unit
      AND u.usage_end_time >= p.price_start_time AND (p.price_end_time IS NULL OR u.usage_end_time < p.price_end_time)
GROUP BY date_trunc('MONTH', u.usage_date)
ORDER BY month DESC;
