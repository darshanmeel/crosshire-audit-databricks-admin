-- Which tables have a row filter?
-- Lists the tables whose rows are filtered per person, and the function that does it.
-- Needs: Any user; shows only what the user may see

SELECT table_catalog, table_schema, table_name, filter_name, target_columns
FROM system.information_schema.row_filters
ORDER BY table_catalog, table_schema, table_name;
