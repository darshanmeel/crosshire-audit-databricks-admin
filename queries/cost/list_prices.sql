-- What is the list price of each SKU, and when did it change?
-- Lists the list prices with the day from which each one applies.
-- Needs: SELECT on system.billing

SELECT sku_name, cloud, usage_unit, currency_code, pricing.default AS list_price, price_start_time, price_end_time
FROM system.billing.list_prices
ORDER BY sku_name, cloud, price_start_time DESC;
