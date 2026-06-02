-- =============================================================================
-- target.usp_process_cloud_spend
-- Resolves all surrogate keys onto raw.cloud_spend and marks processed = 1.
-- This isolates all "lookup" logic in one place so the fact load can be a
-- simple INSERT ... SELECT.
-- =============================================================================

CREATE PROCEDURE target.usp_process_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_process_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        -- dim_date_key as smart key YYYYMMDD
        UPDATE src
        SET    src.dim_date_key = CAST(CONVERT(VARCHAR(8), src.[date], 112) AS INT)
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'resolve dim_date_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_pc_code_key = d.dim_pc_code_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_pc_code d ON d.pc_code = src.pc_code
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 3, 'resolve dim_pc_code_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_subscription_key = d.dim_subscription_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_subscription d ON d.subscription_id = src.subscription_id
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 4, 'resolve dim_subscription_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_resource_group_key = d.dim_resource_group_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_resource_group d ON d.resource_group = src.resource_group
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 5, 'resolve dim_resource_group_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_resource_type_key = d.dim_resource_type_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_resource_type d ON d.resource_provider_type = src.resource_provider_type
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 6, 'resolve dim_resource_type_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_meter_key = d.dim_meter_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_meter d ON d.meter_guid = src.meter_guid
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 7, 'resolve dim_meter_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_data_center_key = d.dim_data_center_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_data_center d ON d.location_code = src.location_code
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 8, 'resolve dim_data_center_key', @rowcount, @runstart;

        UPDATE src
        SET    src.dim_geography_key = d.dim_geography_key
        FROM   raw.cloud_spend src
        INNER  JOIN target.dim_geography d ON d.geo_code = src.geo
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 9, 'resolve dim_geography_key', @rowcount, @runstart;

        -- mark processed
        UPDATE src
        SET    src.processed = 1
        FROM   raw.cloud_spend src
        WHERE  src.processed = 0 AND src.pipeline_run_id = @pipelinerunid;
        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 10, 'mark processed = 1', @rowcount, @runstart;

        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO
