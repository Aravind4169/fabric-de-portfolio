-- =============================================================================
-- Dimension upsert procedures.
-- All read from raw.cloud_spend (current batch only:
--   processed = 0 AND pipeline_run_id = @pipelinerunid)
-- and INSERT missing members; a couple also apply Type-1 updates.
-- audit.usp_log_proc_step / audit.usp_log_proc_failure are assumed to exist.
-- =============================================================================


-- -----------------------------------------------------------------------------
-- dim_pc_code  (insert-only)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_pc_code_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_pc_code_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_pc_code (pc_code, created_date, last_updated_date)
        SELECT DISTINCT src.pc_code, SYSUTCDATETIME(), SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.pc_code IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_pc_code d WHERE d.pc_code = src.pc_code
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new pc_codes', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_subscription  (insert + Type-1 name update)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_subscription_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_subscription_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        -- insert new subscriptions
        INSERT INTO target.dim_subscription (subscription_id, subscription_name, created_date, last_updated_date)
        SELECT DISTINCT src.subscription_id, src.subscription_name, SYSUTCDATETIME(), SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.subscription_id IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_subscription d WHERE d.subscription_id = src.subscription_id
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new subscriptions', @rowcount, @runstart;

        -- Type-1 update on name change
        UPDATE d
        SET    d.subscription_name = s.subscription_name,
               d.last_updated_date = SYSUTCDATETIME()
        FROM   target.dim_subscription d
        INNER  JOIN (
                 SELECT subscription_id, MAX(subscription_name) AS subscription_name
                 FROM   raw.cloud_spend
                 WHERE  processed = 0 AND pipeline_run_id = @pipelinerunid
                 GROUP  BY subscription_id
        ) s ON s.subscription_id = d.subscription_id
        WHERE  ISNULL(d.subscription_name, '') <> ISNULL(s.subscription_name, '');

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 3, 'update changed names', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_resource_group  (insert-only)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_resource_group_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_resource_group_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_resource_group (resource_group, created_date, last_updated_date)
        SELECT DISTINCT src.resource_group, SYSUTCDATETIME(), SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.resource_group IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_resource_group d WHERE d.resource_group = src.resource_group
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new resource_groups', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_resource_type  (insert-only)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_resource_type_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_resource_type_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_resource_type (resource_provider_type, created_date, last_updated_date)
        SELECT DISTINCT src.resource_provider_type, SYSUTCDATETIME(), SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.resource_provider_type IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_resource_type d
                WHERE  d.resource_provider_type = src.resource_provider_type
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new resource_types', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_meter  (insert-only; multi-column natural key, picks MAX for attributes
--             to guarantee deterministic single-row insert per meter_guid)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_meter_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_meter_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_meter
            (meter_guid, meter_category, meter_subcategory, meter_name,
             meter_region, unit_of_measure, created_date, last_updated_date)
        SELECT  src.meter_guid,
                MAX(src.meter_category),
                MAX(src.meter_subcategory),
                MAX(src.meter_name),
                MAX(src.meter_region),
                MAX(src.unit_of_measure),
                SYSUTCDATETIME(),
                SYSUTCDATETIME()
        FROM    raw.cloud_spend src
        WHERE   src.processed = 0
          AND   src.pipeline_run_id = @pipelinerunid
          AND   src.meter_guid IS NOT NULL
          AND   NOT EXISTS (
                  SELECT 1 FROM target.dim_meter d WHERE d.meter_guid = src.meter_guid
          )
        GROUP BY src.meter_guid;

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new meters', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_data_center  (insert-only)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_data_center_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_data_center_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_data_center (location_code, created_date, last_updated_date)
        SELECT DISTINCT src.location_code, SYSUTCDATETIME(), SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.location_code IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_data_center d WHERE d.location_code = src.location_code
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new data_centers', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO


-- -----------------------------------------------------------------------------
-- dim_geography  (insert-only; derives name & type inline from the geo code)
-- -----------------------------------------------------------------------------
CREATE PROCEDURE target.usp_update_dim_geography_from_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_update_dim_geography_from_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        INSERT INTO target.dim_geography (geo_code, geo_name, geo_type, created_date, last_updated_date)
        SELECT DISTINCT
               src.geo,
               CASE src.geo
                    WHEN 'NAM' THEN 'North America'
                    WHEN 'EUR' THEN 'Europe'
                    WHEN 'APAC' THEN 'Asia Pacific'
                    WHEN 'LATAM' THEN 'Latin America'
                    ELSE src.geo
               END,
               CASE
                    WHEN src.geo IN ('NAM','EUR','APAC','LATAM') THEN 'Region'
                    ELSE 'Unknown'
               END,
               SYSUTCDATETIME(),
               SYSUTCDATETIME()
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0
          AND  src.pipeline_run_id = @pipelinerunid
          AND  src.geo IS NOT NULL
          AND  NOT EXISTS (
                SELECT 1 FROM target.dim_geography d WHERE d.geo_code = src.geo
          );

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'insert new geographies', @rowcount, @runstart;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO
