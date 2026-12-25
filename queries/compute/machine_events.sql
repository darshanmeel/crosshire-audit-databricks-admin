-- What did our classic machines do: start, run, stop?
-- Counts what the machines of classic clusters did: started, ran, stopped.
-- Needs: SELECT on system.compute

SELECT workspace_id, node_type, availability_type, event_type, state, COUNT(*) AS events, COUNT(DISTINCT instance_id) AS machines
FROM system.compute.instance_events
WHERE event_time >= current_date() - INTERVAL 7 DAYS
GROUP BY ALL
ORDER BY events DESC;
