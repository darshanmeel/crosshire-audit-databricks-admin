-- Which workspaces do we have, and what are they called?
-- Lists the workspaces with name, address and state.
-- Needs: SELECT on system.access

SELECT workspace_id, workspace_name, workspace_url, status, create_time
FROM system.access.workspaces_latest
ORDER BY workspace_name;
