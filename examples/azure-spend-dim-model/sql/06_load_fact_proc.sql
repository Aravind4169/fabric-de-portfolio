-- =============================================================================
-- target.usp_load_fact_cloud_spend
-- Idempotent fact load.
--
-- Dedup grain: (dim_date_key, dim_subscription_key)
--   - Safe for partial reloads (one subscription at a time): only that
--     subscription's rows on those dates are deleted.
--   - Correct for full daily reloads: all rows for the loaded dates and
--     subscriptions are wiped and re-inserted from the freshly resolved raw
--     batch.
--   - Cheaper than a row-by-row MERGE on a wide composite grain.
-- =============================================================================

CREATE PROCEDURE target.usp_load_fact_cloud_spend
    @pipelinerunid VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @procname VARCHAR(200) = 'target.usp_load_fact_cloud_spend';
    DECLARE @runstart DATETIME2(3) = SYSUTCDATETIME();
    DECLARE @rowcount INT;

    BEGIN TRY
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 1, 'start', 0, @runstart;

        -- delete existing fact rows for the (date, subscription) combinations
        -- that appear in the current raw batch
        DELETE f
        FROM   target.fact_cloud_spend f
        INNER  JOIN (
                  SELECT DISTINCT dim_date_key, dim_subscription_key
                  FROM   raw.cloud_spend
                  WHERE  pipeline_run_id = @pipelinerunid
        ) b
          ON b.dim_date_key         = f.dim_date_key
         AND b.dim_subscription_key = f.dim_subscription_key;

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 2, 'delete reloaded grain', @rowcount, @runstart;

        -- insert fresh rows
        INSERT INTO target.fact_cloud_spend
            (dim_date_key, dim_pc_code_key, dim_subscription_key,
             dim_resource_group_key, dim_resource_type_key, dim_meter_key,
             dim_data_center_key, dim_geography_key,
             service_id, resource_name, cost, qty,
             pipeline_run_id, created_date, last_updated_date)
        SELECT  src.dim_date_key,
                src.dim_pc_code_key,
                src.dim_subscription_key,
                src.dim_resource_group_key,
                src.dim_resource_type_key,
                src.dim_meter_key,
                src.dim_data_center_key,
                src.dim_geography_key,
                src.service_id,
                src.resource_name,
                src.cost,
                src.qty,
                @pipelinerunid,
                SYSUTCDATETIME(),
                SYSUTCDATETIME()
        FROM    raw.cloud_spend src
        WHERE   src.pipeline_run_id = @pipelinerunid;

        SET @rowcount = @@ROWCOUNT;
        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 3, 'insert fact rows', @rowcount, @runstart;

        EXEC audit.usp_log_proc_step @pipelinerunid, @procname, 99, 'end', 0, @runstart;
    END TRY
    BEGIN CATCH
        DECLARE @errmsg NVARCHAR(4000) = ERROR_MESSAGE();
        EXEC audit.usp_log_proc_failure @pipelinerunid, @procname, @errmsg, @runstart;
        ;THROW;
    END CATCH
END;
GO
