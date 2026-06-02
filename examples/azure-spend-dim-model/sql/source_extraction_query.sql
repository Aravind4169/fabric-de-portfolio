-- =============================================================================
-- Source extraction query.
-- Executed by the ingestion pipeline's copy activity against the source
-- database; the result set lands in raw.cloud_spend after a truncate.
--
-- Window: trailing 7 days.
-- Aggregation: pre-rolled at the source to the same grain the raw table
-- uses, to keep network volume and warehouse compute down.
-- =============================================================================

SELECT
    CAST([Date] AS DATE)         AS [date],
    [DeptCode]                   AS [pc_code],
    [ServiceId]                  AS [service_id],
    [SubscriptionId]             AS [subscription_id],
    [SubscriptionName]           AS [subscription_name],
    [ResourceGroup]              AS [resource_group],
    [ResourceProviderType]       AS [resource_provider_type],
    [ResourceName]               AS [resource_name],
    [MeterGUID]                  AS [meter_guid],
    [MeterCategory]              AS [meter_category],
    [MeterSubcategory]           AS [meter_subcategory],
    [MeterName]                  AS [meter_name],
    [MeterRegion]                AS [meter_region],
    [UnitOfMeasure]              AS [unit_of_measure],
    [LocationCode]               AS [location_code],
    [Geo]                        AS [geo],
    SUM([Cost])                  AS [cost],
    SUM([Qty])                   AS [qty]
FROM   [dbo].[vw_cloud_spend_daily]
WHERE  [Date] >= DATEADD(DAY, -6, GETDATE())
   AND [ServiceGroupId] IN ('<service-group-id>')
   AND [CostCategoryName] = '<cost-category>'
GROUP BY
    CAST([Date] AS DATE),
    [DeptCode], [ServiceId], [SubscriptionId], [SubscriptionName],
    [ResourceGroup], [ResourceProviderType], [ResourceName], [MeterGUID],
    [MeterCategory], [MeterSubcategory], [MeterName], [MeterRegion],
    [UnitOfMeasure], [LocationCode], [Geo];
