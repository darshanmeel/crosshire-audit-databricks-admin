# 100 Databricks queries for everyday questions

Each query answers one question about your Databricks account: who can read what, what ran, what failed, what it used. They only read; nothing is changed.

**[Open the page with all queries](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html)**: what each one does, how to read the result, which right it needs, and the SQL to copy.

**[Try the Databricks audit demo](https://crosshire.ch/demo/databricks/)** in your browser, with invented data. To run the audit app on your own machine and account, [send an enquiry](https://crosshire.ch/enquiry).

## People and sign-ins

| Question | SQL |
|---|---|
| [Who starts work that runs as somebody else?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#runs_as_somebody_else) | [runs_as_somebody_else.sql](queries/people/runs_as_somebody_else.sql) |
| [Who signs in from where, and which sign-ins fail?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#sign_ins_by_address) | [sign_ins_by_address.sql](queries/people/sign_ins_by_address.sql) |
| [How do people sign in: SSO, password or token?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#ways_to_sign_in) | [ways_to_sign_in.sql](queries/people/ways_to_sign_in.sql) |
| [Who created an access token, and when?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tokens_created) | [tokens_created.sql](queries/people/tokens_created.sql) |
| [Who was active, and when were they last seen?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#active_people) | [active_people.sql](queries/people/active_people.sql) |

## Rights and shares

| Question | SQL |
|---|---|
| [Who has which right on tables and catalogs?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#grants_by_role) | [grants_by_role.sql](queries/rights/grants_by_role.sql) |
| [Who has rights on schemas, connections and storage?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#grants_on_schemas_and_storage) | [grants_on_schemas_and_storage.sql](queries/rights/grants_on_schemas_and_storage.sql) |
| [Which rights go straight to a person, not to a group?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#direct_user_grants) | [direct_user_grants.sql](queries/rights/direct_user_grants.sql) |
| [Who owns our tables?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_owners) | [table_owners.sql](queries/rights/table_owners.sql) |
| [What can every user in the account see or change?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#grants_to_all_users) | [grants_to_all_users.sql](queries/rights/grants_to_all_users.sql) |
| [Who changed admin rights or permissions?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#admin_changes) | [admin_changes.sql](queries/rights/admin_changes.sql) |
| [What do we share outside, and with whom?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#shares) | [shares.sql](queries/rights/shares.sql) |

## Data protection and tags

| Question | SQL |
|---|---|
| [Who read this table?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_readers) | [table_readers.sql](queries/protection/table_readers.sql) |
| [Which columns have a mask?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#column_masks) | [column_masks.sql](queries/protection/column_masks.sql) |
| [Which tables have a row filter?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#row_filters) | [row_filters.sql](queries/protection/row_filters.sql) |
| [Which columns did Databricks find to be sensitive?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#columns_with_personal_data) | [columns_with_personal_data.sql](queries/protection/columns_with_personal_data.sql) |
| [Which sensitive columns have no mask?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#personal_data_without_mask) | [personal_data_without_mask.sql](queries/protection/personal_data_without_mask.sql) |
| [Which tags do we use, and on how many objects?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tags) | [tags.sql](queries/protection/tags.sql) |
| [Which connections to us were blocked?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#blocked_inbound) | [blocked_inbound.sql](queries/protection/blocked_inbound.sql) |
| [Which connections from us were blocked?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#blocked_outbound) | [blocked_outbound.sql](queries/protection/blocked_outbound.sql) |

## What exists

| Question | SQL |
|---|---|
| [Which workspaces do we have, and what are they called?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#workspaces) | [workspaces.sql](queries/objects/workspaces.sql) |
| [What was deleted, by whom, and when?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#objects_dropped) | [objects_dropped.sql](queries/objects/objects_dropped.sql) |
| [Which tables feed this table, and which depend on it?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_lineage) | [table_lineage.sql](queries/objects/table_lineage.sql) |
| [Where does this column go?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#column_lineage) | [column_lineage.sql](queries/objects/column_lineage.sql) |
| [Which catalogs and schemas exist, and who owns them?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#catalogs_and_schemas) | [catalogs_and_schemas.sql](queries/objects/catalogs_and_schemas.sql) |
| [How many tables and views do we have, and of what type?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tables_by_type) | [tables_by_type.sql](queries/objects/tables_by_type.sql) |
| [Which tables exist, as one flat list?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tables) | [tables.sql](queries/objects/tables.sql) |
| [Which views exist?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#views) | [views.sql](queries/objects/views.sql) |
| [Which volumes exist, and who owns them?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#volumes) | [volumes.sql](queries/objects/volumes.sql) |
| [How many jobs, pipelines, clusters and tables do we have?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#object_counts) | [object_counts.sql](queries/objects/object_counts.sql) |

## Tables and storage

| Question | SQL |
|---|---|
| [How big is each table, and how many files does it have?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_size) | [table_size.sql](queries/storage/table_size.sql) |
| [When was each table last read or written?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_last_used) | [table_last_used.sql](queries/storage/table_last_used.sql) |
| [How much of one table is old versions? (a command, one table at a time)](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#storage_of_one_table) | [storage_of_one_table.sql](queries/storage/storage_of_one_table.sql) |
| [How long does one table keep its history? (a command)](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#settings_of_one_table) | [settings_of_one_table.sql](queries/storage/settings_of_one_table.sql) |
| [For which tables does Databricks do the upkeep?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#predictive_optimization_on) | [predictive_optimization_on.sql](queries/storage/predictive_optimization_on.sql) |
| [What upkeep did Databricks run, and did it work?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#upkeep_runs) | [upkeep_runs.sql](queries/storage/upkeep_runs.sql) |
| [Which tables were clustered?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#clustering_activity) | [clustering_activity.sql](queries/storage/clustering_activity.sql) |
| [Which clustering keys did Databricks choose?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#clustering_keys_chosen) | [clustering_keys_chosen.sql](queries/storage/clustering_keys_chosen.sql) |
| [For which columns did Databricks collect statistics?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#statistics_columns) | [statistics_columns.sql](queries/storage/statistics_columns.sql) |
| [How much space did VACUUM free?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#vacuum_result) | [vacuum_result.sql](queries/storage/vacuum_result.sql) |

## Queries

| Question | SQL |
|---|---|
| [Which queries failed, and with what error?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#failed_queries_by_day) | [failed_queries_by_day.sql](queries/queries/failed_queries_by_day.sql) |
| [Which single queries ran the longest?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#longest_queries) | [longest_queries.sql](queries/queries/longest_queries.sql) |
| [Which statements take the most time in total?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#most_time_in_total) | [most_time_in_total.sql](queries/queries/most_time_in_total.sql) |
| [Who runs queries: jobs, dashboards, notebooks or people?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#queries_by_source) | [queries_by_source.sql](queries/queries/queries_by_source.sql) |
| [At what time of day do queries run?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#queries_by_hour) | [queries_by_hour.sql](queries/queries/queries_by_hour.sql) |
| [When do queries wait, and on which warehouse?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#waiting_by_hour) | [waiting_by_hour.sql](queries/queries/waiting_by_hour.sql) |
| [Where does each user's query time go: wait, compile, run?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#time_by_user) | [time_by_user.sql](queries/queries/time_by_user.sql) |
| [Which users' queries run out of memory and write to disk?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#spilling_queries) | [spilling_queries.sql](queries/queries/spilling_queries.sql) |
| [How many files are skipped, and how many are read?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#files_skipped) | [files_skipped.sql](queries/queries/files_skipped.sql) |
| [Which queries write many small files or move a lot of data?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#small_files_written) | [small_files_written.sql](queries/queries/small_files_written.sql) |
| [How often does the cache help?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cache_use) | [cache_use.sql](queries/queries/cache_use.sql) |
| [What ran on one warehouse, query by query?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#queries_of_one_warehouse) | [queries_of_one_warehouse.sql](queries/queries/queries_of_one_warehouse.sql) |
| [Can we read the query text, or is it hidden?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#query_text_visible) | [query_text_visible.sql](queries/queries/query_text_visible.sql) |

## Warehouses and clusters

| Question | SQL |
|---|---|
| [Which clusters exist, and how is each one set up?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#clusters) | [clusters.sql](queries/compute/clusters.sql) |
| [Which SQL warehouses exist, and what size are they?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#warehouses) | [warehouses.sql](queries/compute/warehouses.sql) |
| [When did each warehouse start, stop and scale?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#warehouse_events) | [warehouse_events.sql](queries/compute/warehouse_events.sql) |
| [How many cores and how much memory does each machine type have?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#machine_types) | [machine_types.sql](queries/compute/machine_types.sql) |
| [How busy were the CPU and memory of each cluster?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cluster_load) | [cluster_load.sql](queries/compute/cluster_load.sql) |
| [What did our classic machines do: start, run, stop?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#machine_events) | [machine_events.sql](queries/compute/machine_events.sql) |
| [Which instance pools exist, and how many machines do they keep ready?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#instance_pools) | [instance_pools.sql](queries/compute/instance_pools.sql) |
| [How did the settings of each warehouse change?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#warehouse_setting_changes) | [warehouse_setting_changes.sql](queries/compute/warehouse_setting_changes.sql) |
| [When did each warehouse last run a query?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#warehouse_last_used) | [warehouse_last_used.sql](queries/compute/warehouse_last_used.sql) |
| [Which warehouses have auto-stop off, or a very long wait?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#warehouse_auto_stop_settings) | [warehouse_auto_stop_settings.sql](queries/compute/warehouse_auto_stop_settings.sql) |

## Loads, jobs and pipelines

| Question | SQL |
|---|---|
| [Which jobs exist, on what schedule, and are they paused?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_list_with_schedule) | [job_list_with_schedule.sql](queries/pipelines/job_list_with_schedule.sql) |
| [What ran last night, and how did it end?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_runs_recent) | [job_runs_recent.sql](queries/pipelines/job_runs_recent.sql) |
| [Which jobs failed, and with what code?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#failed_job_runs) | [failed_job_runs.sql](queries/pipelines/failed_job_runs.sql) |
| [Which job tasks failed before their code ran?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#failed_cluster_starts) | [failed_cluster_starts.sql](queries/pipelines/failed_cluster_starts.sql) |
| [Which runs never started, and why?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#runs_never_started) | [runs_never_started.sql](queries/pipelines/runs_never_started.sql) |
| [What are the most common reasons a run ends?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#how_runs_end) | [how_runs_end.sql](queries/pipelines/how_runs_end.sql) |
| [Which runs say "succeeded" although a task failed?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#succeeded_with_failed_tasks) | [succeeded_with_failed_tasks.sql](queries/pipelines/succeeded_with_failed_tasks.sql) |
| [Which jobs needed a retry or a repair?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tasks_with_retries) | [tasks_with_retries.sql](queries/pipelines/tasks_with_retries.sql) |
| [Which runs took the longest?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_runs_longest) | [job_runs_longest.sql](queries/pipelines/job_runs_longest.sql) |
| [Which jobs wait in the queue before they start?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_queue_time) | [job_queue_time.sql](queries/pipelines/job_queue_time.sql) |
| [How long does each job need to set up, run and clean up?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#task_phases) | [task_phases.sql](queries/pipelines/task_phases.sql) |
| [How many runs per day, and what starts them?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_runs_by_day) | [job_runs_by_day.sql](queries/pipelines/job_runs_by_day.sql) |
| [Which jobs have no time limit?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#jobs_no_timeout) | [jobs_no_timeout.sql](queries/pipelines/jobs_no_timeout.sql) |
| [Which tasks come close to their time limit?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tasks_near_timeout) | [tasks_near_timeout.sql](queries/pipelines/tasks_near_timeout.sql) |
| [How many jobs have a health rule?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#jobs_with_health_rule) | [jobs_with_health_rule.sql](queries/pipelines/jobs_with_health_rule.sql) |
| [Which jobs run as somebody other than their creator?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#jobs_run_as_somebody_else) | [jobs_run_as_somebody_else.sql](queries/pipelines/jobs_run_as_somebody_else.sql) |
| [When did each job last run?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#job_last_run) | [job_last_run.sql](queries/pipelines/job_last_run.sql) |
| [Which pipelines exist, and how are they set up?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#pipelines) | [pipelines.sql](queries/pipelines/pipelines.sql) |
| [Which pipeline updates failed or were retried?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#pipeline_update_failures_retries) | [pipeline_update_failures_retries.sql](queries/pipelines/pipeline_update_failures_retries.sql) |
| [Which job, pipeline or notebook writes each table?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#table_writers) | [table_writers.sql](queries/pipelines/table_writers.sql) |
| [Which jobs are deployed from code, and which were made by hand?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#jobs_from_source_control) | [jobs_from_source_control.sql](queries/pipelines/jobs_from_source_control.sql) |

## AI and services

| Question | SQL |
|---|---|
| [Which model serving endpoints exist, and who made them?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#endpoints) | [endpoints.sql](queries/ai/endpoints.sql) |
| [How many requests and errors per endpoint and day?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#endpoint_requests) | [endpoint_requests.sql](queries/ai/endpoint_requests.sql) |
| [Who uses the AI gateway, and how fast is it?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#ai_gateway_users) | [ai_gateway_users.sql](queries/ai/ai_gateway_users.sql) |
| [How many DBUs did each endpoint use?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_serving_endpoint) | [cost_by_serving_endpoint.sql](queries/ai/cost_by_serving_endpoint.sql) |
| [How many tokens and GPU hours did we use?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#tokens_and_gpu_hours) | [tokens_and_gpu_hours.sql](queries/ai/tokens_and_gpu_hours.sql) |
| [How often is each vector search endpoint asked?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#vector_search_requests) | [vector_search_requests.sql](queries/ai/vector_search_requests.sql) |
| [How many people use the Databricks assistant per month?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#assistant_users) | [assistant_users.sql](queries/ai/assistant_users.sql) |

## Cost

| Question | SQL |
|---|---|
| [What did we spend per day, at list price?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_day) | [cost_by_day.sql](queries/cost/cost_by_day.sql) |
| [What did we spend per month?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_month) | [cost_by_month.sql](queries/cost/cost_by_month.sql) |
| [Which Databricks products do we use, and how much?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_product) | [cost_by_product.sql](queries/cost/cost_by_product.sql) |
| [How many DBUs did each warehouse and cluster use per day?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_compute_resource) | [cost_by_compute_resource.sql](queries/cost/cost_by_compute_resource.sql) |
| [How many DBUs did each job use per day?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_job) | [cost_by_job.sql](queries/cost/cost_by_job.sql) |
| [How many DBUs did each notebook use per day?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_notebook) | [cost_by_notebook.sql](queries/cost/cost_by_notebook.sql) |
| [Which tags are on our usage?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#cost_by_tag) | [cost_by_tag.sql](queries/cost/cost_by_tag.sql) |
| [How much data leaves the region or the cloud?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#data_leaving_the_region) | [data_leaving_the_region.sql](queries/cost/data_leaving_the_region.sql) |
| [What is the list price of each SKU, and when did it change?](https://darshanmeel.github.io/crosshire-audit-databricks-admin/readme.html#list_prices) | [list_prices.sql](queries/cost/list_prices.sql) |

## Good to know

- Names such as `my_table` are yours to fill in.
- Tested with invented data. 2 commands could not be tested that way; the page marks them.
- Made by [Crosshire](https://crosshire.ch). The Crosshire audit app for Databricks goes further: it finds waste and risks and says what to change.

## Licence

[MIT](LICENSE-MIT.md) or [Apache 2.0](LICENSE-APACHE.md), as you like.
