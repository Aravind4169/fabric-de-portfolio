# ADR-0001: Adopt a Warehouse-first dimensional model for cloud spend reporting

- **Status:** Accepted
- **Date:** 2026-06-02
- **Decision owner:** Aravindnath Tagore B
- **Context layer:** Microsoft Fabric (Warehouse + Pipelines + Power BI)

## Context

The team needs daily reporting on cloud infrastructure spend, joined to
several slowly-changing reference dimensions (subscription, resource group,
resource type, meter, geography, data centre, and a departmental cost code).
The data lands once per day from a single pre-aggregated source view; the
downstream consumers are Power BI semantic models served from a Fabric
Warehouse that already hosts adjacent fact/dim models for the same domain.

Two architectural choices were on the table:

1. **Warehouse-first** — land into `raw.cloud_spend` in the existing Fabric
   Warehouse, build dims and fact in the same warehouse with T-SQL stored
   procedures, drive orchestration via the existing audit metadata pattern.
2. **Lakehouse-first (medallion)** — land into a Lakehouse `Files/` area,
   build bronze/silver/gold Delta tables with PySpark notebooks, expose
   the gold layer to Power BI via Direct Lake.

## Decision

Adopt **Warehouse-first** for this initial cut.

## Rationale

- **Consistency with existing artefacts.** The warehouse already contains
  the orchestration framework (`audit.etl_load_control`,
  `audit.ingestion_source_config`, `audit.usp_log_proc_step`,
  `audit.usp_log_proc_failure`) and several adjacent fact/dim models that
  follow the same template. Re-using this pattern reduces cognitive load
  for the team and keeps the run lineage / failure-handling story unified.
- **Source shape matches relational modelling.** The source view is
  pre-aggregated and emits a tidy tabular rowset. There is no schema drift,
  no nested/JSON columns, no per-row complexity that would justify Spark.
- **Volume is modest.** Daily volume is well within the comfort zone of
  warehouse-side T-SQL; PySpark gives no measurable performance benefit
  at this scale.
- **Skills + time-to-value.** A T-SQL implementation can be shipped end-to-end
  in days using patterns already in production. A PySpark/Lakehouse rewrite
  would have delayed delivery without changing the user-facing outcome.
- **Idempotency was achievable in T-SQL.** Restartable per-subscription
  reloads, surrogate-key resolution staged on the raw row, and an
  audit-driven proc sequence all map cleanly to stored procedures.

## Consequences

### Positive

- Pipeline shipped end-to-end (raw → 7 dims → fact) using the existing
  orchestration framework.
- Per-subscription reloads are safe: the fact load deletes by
  `(dim_date_key, dim_subscription_key)` before insert, so partial reloads
  of one subscription do not wipe other subscriptions on the same date.
- Full daily reloads remain idempotent.
- Run lineage (`pipeline_run_id`, `processed` flag, audit log rows) is
  consistent with the rest of the warehouse.

### Negative / accepted trade-offs

- The fact and dim logic lives in stored procedures, which are harder to
  unit-test than equivalent PySpark code.
- No Delta-Lake-native features (time travel, schema evolution, ZORDER).
- Reporting consumers must read from the warehouse — there is no Direct
  Lake path on this model.
- Skills coverage for PySpark/Lakehouse on this dataset is **not** built
  by this implementation; that gap is addressed separately (see "Follow-ups").

### Constraints discovered along the way (Fabric Warehouse DDL)

- No `CONSTRAINT` clauses on `CREATE TABLE`.
- No column `DEFAULT` values.
- No enforced foreign keys, no `CHECK` constraints.
- `IDENTITY` is bare — no seed/increment overrides.
- These constraints shaped the DDL but did not change the design intent.

## Follow-ups

- **Reporting view** that splits `resource_provider_type` into
  `resource_provider` + `resource_type` — deferred, to be added under this
  same example.
- **Parameterised pipeline JSON** — deferred until linked services and
  connection strings are extracted to parameters; will be published to the
  portfolio once safe to share.
- **Lakehouse / PySpark counterpart** — tracked separately on the Senior
  Data Engineer roadmap (Phase 2). The intent is to rebuild a slice of
  this model on Delta with PySpark to make the trade-offs concrete and
  produce a side-by-side comparison.

## Related

- `examples/azure-spend-dim-model/README.md` — usage and file layout.
- `examples/azure-spend-dim-model/ARCHITECTURE.md` — implementation detail.
