-- Which columns did Databricks find to be sensitive?
-- Lists the columns in which Databricks found personal data.
-- Needs: SELECT on system.data_classification

SELECT catalog_name, schema_name, table_name, column_name, class_tag, confidence, MAX(latest_detected_time) AS last_found
FROM system.data_classification.results
WHERE class_tag IS NOT NULL
GROUP BY ALL
ORDER BY catalog_name, schema_name, table_name, column_name;
