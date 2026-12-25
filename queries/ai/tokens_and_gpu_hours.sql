-- How many tokens and GPU hours did we use?
-- Shows the tokens, GPU hours and answers of the last 30 days, per product.
-- Needs: SELECT on system.billing

SELECT billing_origin_product AS product, sku_name, usage_type, usage_unit, ROUND(SUM(usage_quantity), 2) AS quantity
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
  AND usage_type IN ('TOKEN', 'GPU_TIME', 'ANSWER')
GROUP BY ALL
ORDER BY product, quantity DESC;
