# Cloud Spend Dimensional Model (Microsoft Fabric Warehouse)

A reference implementation of a star-schema dimensional model for daily cloud
infrastructure spend, built on **Microsoft Fabric Warehouse**. The pattern
shown here is generic — names, identifiers, and business filters are
placeholders.

## What this demonstrates

- **Raw → dim/fact** ELT pattern with idempotent, restartable loads.
- **Audit-driven orchestration**: metadata tables (`audit.etl_load_control`,
  `audit.ingestion_source_config`) drive both the ingestion pipeline and the
  downstream stored-procedure sequence.
- **Type-1 SCDs** for low-volatility business dimensions.
- **Key-resolution stage** that materialises surrogate keys on the raw row
  before the fact load, keeping the fact load a simple `INSERT … SELECT`.
- **Dedup-on-reload grain** for the fact: `DELETE WHERE (date_key,
  subscription_key) IN (incoming batch)` then `INSERT`. This is safe for
  partial reloads (one subscription at a time) and idempotent for full
  daily reloads.
- **Fabric Warehouse–compatible DDL**: bare `IDENTITY` (no seed/increment),
  no `DEFAULT` constraints, no enforced foreign keys, no `CHECK` constraints.

## Architecture

```
┌──────────────────────┐   copy activity   ┌──────────────────────┐
│ Source: vw_cloud_    │  ───────────────► │ raw.cloud_spend      │
│ spend_daily          │  (7-day window)   │ (truncate + load)    │
└──────────────────────┘                   └──────────┬───────────┘
                                                      │
        ┌─────────────────────────────────────────────┼───────────────┐
        │  Stored procs driven by audit.etl_load_control (seq 1..N)  │
        ▼                                             ▼               ▼
  Dim upserts (7)                          usp_process_cloud_spend   usp_load_fact_
  (dim_dept, dim_subscription,             (resolves all surrogate    cloud_spend
   dim_resource_group, dim_resource_type,   keys onto raw row,        (dedup + insert)
   dim_meter, dim_data_center,              marks processed = 1)
   dim_geography)                                                     ▼
                                                              target.fact_cloud_
                                                              spend
```

## File layout

| File | Purpose |
| --- | --- |
| `sql/01_raw_table.sql` | Landing table that the copy activity truncates and reloads |
| `sql/02_dim_tables.sql` | Seven Type-1 dimension tables |
| `sql/03_fact_table.sql` | Grain-explicit fact table |
| `sql/04_dim_load_procs.sql` | One upsert proc per dimension |
| `sql/05_process_raw_proc.sql` | Surrogate-key resolution on the raw row |
| `sql/06_load_fact_proc.sql` | Idempotent fact load (delete-by-grain + insert) |
| `sql/07_audit_metadata.sql` | Sample inserts for the orchestration tables |
| `sql/source_extraction_query.sql` | Source-side query used by the copy activity |

## Conventions

- **Schemas**: `raw` (landing), `target` (dim/fact), `audit` (orchestration).
- **Surrogate keys**: `BIGINT IDENTITY` on every dimension; `dim_date_key`
  is a smart key (`INT`, format `YYYYMMDD`) that joins to a pre-populated
  `dim_date`.
- **Audit columns** on every dimension: `created_date`, `last_updated_date`.
- **Run lineage**: every raw row carries `pipeline_run_id` and a `processed`
  flag. The copy activity populates both via additional column mappings.
- **Logging**: every proc wraps its body in `BEGIN TRY / BEGIN CATCH` and
  calls `audit.usp_log_proc_step` at every meaningful step. (The audit
  framework itself is out of scope here.)

## Notes / things intentionally omitted

- `dim_date` is assumed to exist and be pre-populated; its DDL is not shown.
- The orchestration audit-log table and `usp_log_proc_step` are referenced
  but not defined here — substitute your own logging framework.
- The copy activity / pipeline JSON is not included; only the SQL artifacts
  it depends on are shown.
