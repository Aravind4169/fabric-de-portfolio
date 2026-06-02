-- =============================================================================
-- Sample inserts for the orchestration metadata tables.
-- The audit.* table DDL is out of scope; the columns referenced here reflect
-- the typical shape of an audit-driven ELT framework.
--
-- audit.etl_load_control  drives the sequence in which the stored procs are
--                         executed for a given source.
-- audit.ingestion_source_config  drives the copy activity that lands the raw
--                                table from the source system.
-- =============================================================================


-- -----------------------------------------------------------------------------
-- etl_load_control: ordered proc invocation list for source = 'cloud_spend'
-- -----------------------------------------------------------------------------
INSERT INTO audit.etl_load_control
    (source, sequence, proc_name, proc_type, is_enabled)
VALUES
    ('cloud_spend', 1, 'target.usp_update_dim_pc_code_from_cloud_spend',         'dimension', 1),
    ('cloud_spend', 2, 'target.usp_update_dim_subscription_from_cloud_spend',    'dimension', 1),
    ('cloud_spend', 3, 'target.usp_update_dim_resource_group_from_cloud_spend',  'dimension', 1),
    ('cloud_spend', 4, 'target.usp_update_dim_resource_type_from_cloud_spend',   'dimension', 1),
    ('cloud_spend', 5, 'target.usp_update_dim_meter_from_cloud_spend',           'dimension', 1),
    ('cloud_spend', 6, 'target.usp_update_dim_data_center_from_cloud_spend',     'dimension', 1),
    ('cloud_spend', 7, 'target.usp_update_dim_geography_from_cloud_spend',       'dimension', 1),
    ('cloud_spend', 8, 'target.usp_process_cloud_spend',                         'dimension', 1),
    ('cloud_spend', 9, 'target.usp_load_fact_cloud_spend',                       'fact',      1);


-- -----------------------------------------------------------------------------
-- ingestion_source_config: copy-activity configuration for the raw load
-- -----------------------------------------------------------------------------
INSERT INTO audit.ingestion_source_config
    (source_type,
     source_database_name,
     source_table_or_query,
     source_cluster,
     cluster_alias,
     target_database_name,
     target_schema_name,
     target_table,
     sequence,
     is_active,
     pre_copy_script,
     pipeline_group_number)
VALUES
    ('cloud_spend',
     'source_db',
     -- the actual SELECT lives in source_extraction_query.sql; inlined here
     -- as a placeholder pointer
     '<see sql/source_extraction_query.sql>',
     '<source-cluster-endpoint>',
     'source_alias',
     'MyDevWarehouse',
     'raw',
     'cloud_spend',
     1,
     1,
     'truncate table raw.cloud_spend',
     1);
