-- Which pipelines exist, and how are they set up?
-- Lists the pipelines with type, edition and settings.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, pipeline_id, name, pipeline_type, run_as, settings.serverless AS serverless, settings.continuous AS continuous,
       settings.development AS development, settings.edition AS edition
FROM (SELECT * FROM system.lakeflow.pipelines
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, pipeline_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
ORDER BY name;
