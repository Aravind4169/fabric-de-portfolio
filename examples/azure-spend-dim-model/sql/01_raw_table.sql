-- =============================================================================
-- raw.cloud_spend
-- Landing table for the daily cloud-spend extract.
-- Truncated and reloaded each run by the ingestion pipeline.
-- =============================================================================

CREATE TABLE raw.cloud_spend
(
    [date]                    DATETIME2(6),
    pc_code                   VARCHAR(50),
    service_id                VARCHAR(100),
    subscription_id           VARCHAR(100),
    subscription_name         VARCHAR(500),
    resource_group            VARCHAR(255),
    resource_provider_type    VARCHAR(500),
    resource_name             VARCHAR(500),
    meter_guid                VARCHAR(100),
    meter_category            VARCHAR(255),
    meter_subcategory         VARCHAR(255),
    meter_name                VARCHAR(500),
    meter_region              VARCHAR(100),
    unit_of_measure           VARCHAR(100),
    location_code             VARCHAR(100),
    geo                       VARCHAR(50),
    cost                      DECIMAL(24, 10),
    qty                       DECIMAL(24, 10),

    -- surrogate keys resolved by usp_process_cloud_spend
    dim_date_key              INT,
    dim_pc_code_key           BIGINT,
    dim_subscription_key      BIGINT,
    dim_resource_group_key    BIGINT,
    dim_resource_type_key     BIGINT,
    dim_meter_key             BIGINT,
    dim_data_center_key       BIGINT,
    dim_geography_key         BIGINT,

    -- run-control columns; populated by the copy activity
    processed                 BIT,
    pipeline_run_id           VARCHAR(100)
);
