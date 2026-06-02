-- =============================================================================
-- Dimension tables (Type-1 SCDs)
-- All surrogate keys are bare BIGINT IDENTITY (Fabric Warehouse constraint).
-- No DEFAULTs, no enforced FKs, no CHECK constraints.
-- =============================================================================

CREATE TABLE target.dim_pc_code
(
    dim_pc_code_key     BIGINT IDENTITY,
    pc_code             VARCHAR(50),
    created_date        DATETIME2(3),
    last_updated_date   DATETIME2(3)
);

CREATE TABLE target.dim_subscription
(
    dim_subscription_key  BIGINT IDENTITY,
    subscription_id       VARCHAR(100),
    subscription_name     VARCHAR(500),
    created_date          DATETIME2(3),
    last_updated_date     DATETIME2(3)
);

CREATE TABLE target.dim_resource_group
(
    dim_resource_group_key  BIGINT IDENTITY,
    resource_group          VARCHAR(255),
    created_date            DATETIME2(3),
    last_updated_date       DATETIME2(3)
);

CREATE TABLE target.dim_resource_type
(
    dim_resource_type_key   BIGINT IDENTITY,
    resource_provider_type  VARCHAR(500),
    created_date            DATETIME2(3),
    last_updated_date       DATETIME2(3)
);

CREATE TABLE target.dim_meter
(
    dim_meter_key       BIGINT IDENTITY,
    meter_guid          VARCHAR(100),
    meter_category      VARCHAR(255),
    meter_subcategory   VARCHAR(255),
    meter_name          VARCHAR(500),
    meter_region        VARCHAR(100),
    unit_of_measure     VARCHAR(100),
    created_date        DATETIME2(3),
    last_updated_date   DATETIME2(3)
);

CREATE TABLE target.dim_data_center
(
    dim_data_center_key  BIGINT IDENTITY,
    location_code        VARCHAR(100),
    created_date         DATETIME2(3),
    last_updated_date    DATETIME2(3)
);

CREATE TABLE target.dim_geography
(
    dim_geography_key   BIGINT IDENTITY,
    geo_code            VARCHAR(50),
    geo_name            VARCHAR(100),
    geo_type            VARCHAR(50),
    created_date        DATETIME2(3),
    last_updated_date   DATETIME2(3)
);
