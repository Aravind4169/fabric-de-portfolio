-- =============================================================================
-- target.fact_cloud_spend
-- Grain: one row per (date, pc_code, subscription, resource_group,
--                     resource_type, resource_name, meter, data_center, geography)
-- =============================================================================

CREATE TABLE target.fact_cloud_spend
(
    dim_date_key            INT     NOT NULL,
    dim_pc_code_key         BIGINT  NOT NULL,
    dim_subscription_key    BIGINT  NOT NULL,
    dim_resource_group_key  BIGINT  NOT NULL,
    dim_resource_type_key   BIGINT  NOT NULL,
    dim_meter_key           BIGINT  NOT NULL,
    dim_data_center_key     BIGINT  NOT NULL,
    dim_geography_key       BIGINT  NOT NULL,
    service_id              VARCHAR(100),
    resource_name           VARCHAR(500),
    cost                    DECIMAL(24, 10),
    qty                     DECIMAL(24, 10),
    pipeline_run_id         VARCHAR(100),
    created_date            DATETIME2(3),
    last_updated_date       DATETIME2(3)
);
