-- How much of one table is old versions? (a command, one table at a time)
-- Shows how much of one table is live data, old versions and files that VACUUM can remove. Put in your table.
-- Needs: A right that allows ANALYZE on the table

ANALYZE TABLE my_catalog.my_schema.my_table COMPUTE STORAGE METRICS;
