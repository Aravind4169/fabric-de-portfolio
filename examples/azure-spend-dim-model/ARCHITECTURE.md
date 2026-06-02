# Architecture — Cloud Spend Dimensional Model

This document explains *how* the pieces in `examples/azure-spend-dim-model/`
fit together. See [`README.md`](./README.md) for the high-level overview and
[`docs/adr/0001-warehouse-first-dimensional-model.md`](../../docs/adr/0001-warehouse-first-dimensional-model.md)
for *why* the design is Warehouse-first.

---

## End-to-end flow

```
┌──────────────────────┐   Copy activity      ┌──────────────────────────┐
│ Source view          │  (7-day window,      │ raw.cloud_spend          │
│ vw_cloud_spend_daily │   pre-aggregated)    │ - pipeline_run_id        │
└──────────────────────┘  ──────────────────► │ - processed = 0          │
                                              │ - 7 surrogate-key cols   │
                                              │   (NULL on landing)      │
                                              └──────────┬───────────────┘
                                                         │
                       audit.etl_load_control (seq 1..9) │
        ┌────────────────────────────────────────────────┼────────────────────┐
        │                                                ▼                    │
        │  Sequence 1..7  (type = 'dimension')                                │
        │  usp_update_dim_dept_from_cloud_spend                               │
        │  usp_update_dim_subscription_from_cloud_spend                       │
        │  usp_update_dim_resource_group_from_cloud_spend                     │
        │  usp_update_dim_resource_type_from_cloud_spend                      │
        │  usp_update_dim_meter_from_cloud_spend                              │
        │  usp_update_dim_data_center_from_cloud_spend                        │
        │  usp_update_dim_geography_from_cloud_spend                          │
        │                                                                    │
        │  Sequence 8     (type = 'dimension')                                │
        │  usp_process_cloud_spend                                            │
        │   → 8 UPDATEs that resolve every surrogate key onto the raw row    │
        │   → final UPDATE sets processed = 1                                 │
        │                                                                    │
        │  Sequence 9     (type = 'fact')                                     │
        │  usp_load_fact_cloud_spend                                          │
        │   → DELETE FROM fact WHERE (dim_date_key, dim_subscription_key)    │
        │       IN (SELECT ... FROM raw WHERE processed = 1)                  │
        │   → INSERT … SELECT from raw                                        │
        └────────────────────────────────────────────────────────────────────┘
                                         │
                                         ▼
                            target.fact_cloud_spend
                                         │
                                         ▼
                               Power BI semantic model
```

---

## Why this shape

### 1. Raw lands "dirty" with placeholders for keys

`raw.cloud_spend` includes the 7 surrogate-key columns up front
(`dim_dept_key`, `dim_subscription_key`, …) but they are left NULL during
copy. This avoids a second physical table for the "enriched raw" stage and
keeps the surface area small.

### 2. Dimensions are loaded *before* keys are resolved

Each dimension proc is **insert-only** (or insert + Type-1 update for
`dim_subscription`, where the friendly name can change). They read distinct
keys from `raw.cloud_spend WHERE processed = 0` and add any missing rows
to the dim. They do not touch the raw row.

After all 7 dims run, every business key on every raw row has a
corresponding surrogate key in some `target.dim_*`.

### 3. Key resolution is a single dedicated step

`usp_process_cloud_spend` runs 8 UPDATEs (one per dim + a final flag
update). Each UPDATE joins `raw` to a `target.dim_*` on the business key
and writes the surrogate key back onto the raw row. The final UPDATE flips
`processed = 0 → 1`.

This means the fact load itself can be a trivial `INSERT … SELECT` — no
joins, no lookups, no orchestration. The fact proc stays simple and fast.

### 4. The fact load is dedup-by-grain, not truncate-and-reload

`usp_load_fact_cloud_spend` deletes only the rows in the fact whose
`(dim_date_key, dim_subscription_key)` appears in the incoming processed
batch, then inserts the new rows. This is the smallest-meaningful grain
for safe reloads.

This matters when a single subscription is reloaded in isolation — for
example to backfill or correct one subscription's data. A naive
truncate-and-reload would erase other subscriptions on the same date; a
naive `MERGE` on all 8 keys would not deduplicate consistently.

For a full daily reload (all subscriptions) the same logic produces an
idempotent overwrite.

### 5. Orchestration is metadata-driven, not hard-coded

A single calling pipeline reads `audit.etl_load_control` for
`source = 'cloud_spend'` ordered by `sequence`. The execution order is
therefore a data change, not a pipeline change — and the same calling
pipeline works for every fact/dim source modelled this way.

### 6. Every proc follows the same template

```sql
CREATE PROCEDURE target.usp_<name>
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        EXEC audit.usp_log_proc_step @proc_name = '...', @step = 'start';

        -- one or more operational steps, each logged after success
        ...

        EXEC audit.usp_log_proc_step @proc_name = '...', @step = 'end';
    END TRY
    BEGIN CATCH
        EXEC audit.usp_log_proc_failure @proc_name = '...';
        THROW;
    END CATCH;
END
```

Consistency across procs means failure handling, observability and on-call
runbooks are uniform across the warehouse.

---

## Grain and keys at a glance

| Object | Grain | Surrogate key |
| --- | --- | --- |
| `raw.cloud_spend` | One row per source row in the 7-day window | n/a |
| `target.dim_*` (7) | One row per business key | `BIGINT IDENTITY` |
| `target.fact_cloud_spend` | One row per `(dim_date_key, dim_subscription_key, …)` combination | n/a |
| `dim_date` (external) | One row per calendar day | `INT YYYYMMDD` smart key |

---

## What is intentionally not in this example

- **`dim_date` DDL** — assumed pre-populated in the warehouse.
- **`audit.usp_log_proc_step` / `usp_log_proc_failure` bodies** — referenced
  but not redefined; substitute your own logging framework.
- **Pipeline JSON** — deferred until parameterised so connection strings and
  linked services can be safely shared.
- **Reporting view** that splits `resource_provider_type` — deferred to a
  follow-up commit.

---

## Trade-offs the design accepts

- Stored procedures are harder to unit-test than PySpark functions. The
  audit log is the test signal in production; explicit unit tests are not
  part of this example.
- No Delta-native features (time travel, schema evolution, ZORDER). For
  this dataset's volume and shape, the warehouse path is adequate.
- The fact load is correct under the **assumed grain**
  `(dim_date_key, dim_subscription_key)`. If business rules later require a
  finer grain (e.g. include resource group), `usp_load_fact_cloud_spend`'s
  `DELETE` predicate must change in lockstep.
