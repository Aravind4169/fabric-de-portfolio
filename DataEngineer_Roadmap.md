# Senior Data Engineer Roadmap — Aravindnath Tagore B

**Owner:** Aravindnath Tagore B
**Current role:** Data Engineer (titled *Business Analyst*) · Microsoft, London
**Start:** 2026-06-01 · **Target:** 2026-11-29 (6 months)
**Effort budget:** 5–6 focused hours/week (~130 hours total)
**Playground:** `D365_CC_Unified_Warehouse_Dev` (Fabric Warehouse) + a new companion Lakehouse + a personal GitHub repo
**Working partner:** GitHub Copilot in VS Code (this is "we" below) with MSSQL + Fabric MCP servers connected

---

## What "Achievable" Means Here

This plan is calibrated to **one person, working evenings/weekends, with a day job**. Three principles:

1. **Default to "shipped, small and ugly"** over "polished and never done." A working notebook beats a perfect one that doesn't exist.
2. **Every phase has ONE headline deliverable** — if everything else slips, that's the thing that *must* ship.
3. **AI does the boilerplate, you do the thinking.** Copilot drafts; you decide, rewrite, and verify.

If a week is bad, **skip side tasks, never the headline deliverable**. Slipping is fine — we'll just shift the Gantt by a week and keep moving.

---

## Three Strategic Goals (don't lose sight of these)

1. **Title + level corrected internally** *Business Analyst (L58) → Senior Data Engineer* — backed by written evidence, with a confirmed submission and decision date.
2. **3 real technical gaps closed**: PySpark/Python, streaming/Mirroring, dbt-fabric + testing. (Python is the gap you've named as weighing on you — it gets first priority in Phase 2.)
3. **Optionality is real, not theoretical** — at least one warm external conversation per month with a sponsor-licensed UK employer, so the internal path isn't the *only* path.

Everything else (Purview, OSS PR, 5 blog posts, Databricks cert, public profile) is **bonus**. Don't let it crowd out the three above.

> **Context note (added 2026-05-29):** This roadmap sits inside a real situation — title mismatch at L58, salary stagnation, a 6-month "it's with Amy" that may never have actually been submitted, and a manager comment ("junior") that revealed the internal framing. The roadmap is no longer just a learning plan; it's evidence-gathering for the title case **and** a hedge against the internal path stalling further. Both paths run in parallel.

---

## How We Work Together Each Week (the rhythm)

| Day | Action | Time |
|---|---|---|
| **Mon (lunch)** | Open this file, pick 2 tasks for the week, mark them 🟡. | 10 min |
| **Mid-week (1 evening)** | Real work session — code/notebook/ADR. Use me (Copilot) live. | 90–120 min |
| **Weekend (1 morning)** | Second work session + commit + journal entry. | 90–120 min |
| **Fri (5 min)** | Move statuses, push to repo. | 5 min |

**Total: ~4 hours/week minimum, 6 hours/week ideal.** Skip a week if life happens — just shift the timeline.

---

## What I (Your AI Co-Pilot) Can Actively Do With You

These are things we've already proven work in our chats — use them as the working pattern.

| You bring | I do |
|---|---|
| A connection to `D365_CC_Unified_Warehouse_Dev` | Run discovery / profiling queries, summarise schemas, audit SCD patterns |
| A new lakehouse + entity name | Draft PySpark Bronze/Silver/Gold notebooks cell-by-cell |
| An existing stored proc | Convert to dbt-fabric model with tests; explain each change |
| An execution plan or `df.explain()` output | Interpret it, suggest tuning, explain *why* |
| A draft of ADR / blog post / README | Rewrite, sharpen, fact-check |
| A topic you don't understand | Explain from first principles, then quiz you |
| A finished phase | Update this roadmap file, generate promotion-case bullets |

**What I can't do:** click in your Fabric portal, run jobs on your capacity, see your internal artefacts. You're the hands; I'm the brain-on-tap.

---

## Skills Map (condensed)

### ✅ Already strong (don't waste cycles)
Fabric Warehouse/Lakehouse/Pipelines · ADF · Power BI + DAX · T-SQL + stored procs · KQL · Kimball + SCDs · Azure DevOps basics · Power Automate · Early MCP/RAG · DP-203 + PL-300

### ⚠️ The 6 gaps we'll actually close (in priority order)
1. **PySpark + Delta internals** (Phase 2)
2. **Streaming / Mirroring** (Phase 3)
3. **dbt-fabric + automated testing** (Phase 4)
4. **Fabric CI/CD with `fabric-cicd`** (Phase 4)
5. **Cost & query tuning at senior level** (Phase 5)
6. **Production-grade AI agent with evals** (Phase 6)

### 🟢 Stretch (only if ahead of schedule)
Databricks Unity Catalog · Purview lineage · OSS PR · External CFP · DP-600 · SQLMesh · Local LLM track

---

## 6-Month Timeline

```mermaid
gantt
    title Realistic 6-Month Plan
    dateFormat YYYY-MM-DD
    section Phase 1
    Foundation + Promo Case  :p1, 2026-06-01, 14d
    section Phase 2
    PySpark + Delta          :p2, after p1, 28d
    section Phase 3
    Streaming + Mirroring    :p3, after p2, 21d
    section Phase 4
    dbt + Tests + CI/CD      :p4, after p3, 28d
    section Phase 5
    Cost + Tuning            :p5, after p4, 21d
    section Phase 6
    AI Agent + Capstone      :p6, after p5, 28d
    section Cert
    DP-700 study + exam      :cert, 2026-08-01, 60d
    section Buffer
    Catch-up + Promo deck    :buf, 2026-10-19, 42d
```

---

## Phase 1 — Foundation & Promotion Case
**Weeks 1–2 · Jun 1 – Jun 14 · Effort: ~10 hrs**

🎯 **Headline deliverable:** Public GitHub repo `fabric-de-portfolio` exists with a real README, first ADR committed, **and you've booked the title-correction 1:1 with your manager.**

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 1.1 | Create GitHub repo `fabric-de-portfolio` (public, MIT licence) | Repo + README | You | ⬜ |
| 1.2 | Pick **one D365 entity** to follow through Phases 2–6 (e.g., Cases / Activities) | Entity name in README | You | ⬜ |
| 1.3 | Warehouse inventory: schemas, top 20 tables, current SCD patterns | `/docs/warehouse-inventory.md` | **We do together** — I run queries, you commit | ⬜ |
| 1.4 | Tooling: VS Code, Python 3.11, `uv`, `az`, `fabric-cli` | Verified versions | You | ⬜ |
| 1.5 | **ADR-0001** "Adopt medallion lakehouse beside D365 warehouse" | `/docs/adr/0001-*.md` | We draft together | ⬜ |
| 1.6 | **Promotion case** doc started (private) — scope, impact, gap evidence | `/career/promotion-case.md` | I interview you, you commit | ⬜ |
| 1.7 | **Pin Richard down — in writing.** Email: "Can you confirm what's been submitted to Amy, when, and the realistic decision date?" | Email sent + reply saved | **You — this week** | ⬜ |
| 1.8 | **One recruiter call** (Tenth Revolution or Harnham) — 30 min, no CV, no commitment. Learn your market rate. | Notes in `/career/market-research.md` | **You — this month** | ⬜ |
| 1.9 | **Call EAP** for free, confidential financial counselling | Done (no artefact needed) | **You — this week** | ⬜ |
| 1.10 | **Check CARES Employee Relief Fund** eligibility | Application submitted if eligible | **You — this week** | ⬜ |

**If only ONE thing ships:** Task 1.7 (pin Richard down in writing). Everything else can slip a week. "It's with Amy" is not a status — written confirmation of submission + decision date is.

**Non-negotiable this month:** Tasks 1.8, 1.9, 1.10 — these are about *you*, not the title. EAP and CARES are independent of the work situation. The recruiter call is insurance, not betrayal.

---

## Phase 2 — PySpark + Delta + Medallion
**Weeks 3–6 · Jun 15 – Jul 12 · Effort: ~25 hrs**

🎯 **Headline deliverable:** Bronze → Silver → Gold medallion lakehouse working for ONE D365 entity, committed to GitHub, with a Power BI report on top.

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 2.1 | Create Lakehouse `lh_d365_medallion_dev` in your sandbox workspace | Lakehouse exists | You | ⬜ |
| 2.2 | Bronze ingestion (PySpark, schema-on-read, raw Delta) | `01_bronze.ipynb` | We pair-program | ⬜ |
| 2.3 | Silver: typed, deduplicated, cleansed Delta | `02_silver.ipynb` | We pair-program | ⬜ |
| 2.4 | Gold: 1 fact + 2 dims (star), hash-based SCD2 in PySpark | `03_gold.ipynb` | We pair-program | ⬜ |
| 2.5 | Apply `OPTIMIZE`, `VACUUM`, `ZORDER`, V-Order — note before/after | Short benchmark log | You run, I interpret | ⬜ |
| 2.6 | Power BI Direct Lake report on Gold | `.pbix` + screenshot in repo | You | ⬜ |
| 2.7 | **ADR-0002** "Warehouse vs Lakehouse for entity X" | `/docs/adr/0002-*.md` | We draft together | ⬜ |
| 2.8 | **Blog post #1**: "Hash-based SCD2 in PySpark on Fabric" | Published on dev.to or Medium | I outline, you write | ⬜ |

**If only ONE thing ships:** Task 2.4 (Gold layer notebook with SCD2). That's the technical proof of PySpark fluency.

**Skip without guilt:** Task 2.6 (Power BI report — you already do these every day).

---

## Phase 3 — Streaming & Mirroring
**Weeks 7–9 · Jul 13 – Aug 2 · Effort: ~18 hrs**

🎯 **Headline deliverable:** A live **Mirrored Database** in your sandbox with a documented latency comparison vs. one of your existing ADF batch jobs.

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 3.1 | Stand up a **Mirrored Database** (Azure SQL or Fabric SQL DB source) | Mirrored DB visible | You | ⬜ |
| 3.2 | Latency + freshness comparison: ADF batch vs Mirroring | `/docs/mirroring-vs-adf.md` with numbers | We analyse together | ⬜ |
| 3.3 | **Eventstream** demo: source → KQL Eventhouse → Activator alert | Working alert (screenshot) | You build, I help with KQL | ⬜ |
| 3.4 | **ADR-0003** "Mirroring vs ADF CDC for entity X" | `/docs/adr/0003-*.md` | We draft together | ⬜ |
| 3.5 | **Blog post #2**: "Mirroring vs ADF CDC — when each wins" | Published | I outline, you write | ⬜ |

**If only ONE thing ships:** Task 3.1 + 3.2 — Mirroring stood up and benchmarked. That's the entire learning goal.

**Skip without guilt:** Task 3.3 (Eventstream). Comes back in Phase 6 as part of the AI agent if needed.

---

## Phase 4 — dbt-fabric, Tests & CI/CD
**Weeks 10–13 · Aug 3 – Aug 30 · Effort: ~25 hrs**

🎯 **Headline deliverable:** **One** existing stored proc converted to a dbt-fabric model with passing tests, deployed via `fabric-cicd` from a Git PR.

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 4.1 | Install **dbt-fabric**, scaffold project against `D365_CC_Unified_Warehouse_Dev` | `/dbt/` folder | You set up, I troubleshoot | ⬜ |
| 4.2 | Convert **ONE** stored proc → dbt model with `unique`/`not_null` tests | Model + green `dbt test` output | We pair, line-by-line | ⬜ |
| 4.3 | Adopt **`fabric-cicd`** — deploy one notebook + lakehouse dev→test | Working YAML pipeline | We build together | ⬜ |
| 4.4 | **Great Expectations** suite on the Silver table from Phase 2 | Validation report | We pair | ⬜ |
| 4.5 | **ADR-0004** "dbt-fabric vs stored procs for Gold" | `/docs/adr/0004-*.md` | We draft together | ⬜ |
| 4.6 | **Blog post #3** (bonus, if ahead): "Migrating Fabric stored procs to dbt" | Published | Bonus | ⬜ |

**If only ONE thing ships:** Task 4.2 — one proc, one dbt model, one passing test. That alone moves you from 1/10 to 5/10 on dbt fluency.

**Skip without guilt:** Task 4.4 (GX) and 4.6 (blog #3) — both are nice-to-haves this phase.

---

## Phase 5 — Cost & Performance
**Weeks 14–16 · Aug 31 – Sep 20 · Effort: ~18 hrs**

🎯 **Headline deliverable:** **One** real query tuning case study with before/after metrics, plus a CU dashboard you've shown your manager.

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 5.1 | Install **Fabric Capacity Metrics** app; build a 1-page CU-by-item view | Power BI page screenshot | You | ⬜ |
| 5.2 | Tune one slow stored proc — capture plans + timings before/after | `/docs/tuning-case-study.md` | We pair on plan analysis | ⬜ |
| 5.3 | Share the CU dashboard with your manager (informal — "here's what I noticed") | Done | **You** | ⬜ |
| 5.4 | **ADR-0005** "Distribution & partitioning strategy for FactX" | `/docs/adr/0005-*.md` | We draft together | ⬜ |
| 5.5 | (Bonus) Purview lineage screenshot on one pipeline | Image in repo | Bonus | ⬜ |

**If only ONE thing ships:** Task 5.2 + 5.3 — one tuned query + manager sees the cost dashboard. Real-world impact, visible to leadership.

**Skip without guilt:** Task 5.5 (Purview — known time-sink, low return for one person).

---

## Phase 6 — Production AI Agent + Capstone
**Weeks 17–20 · Sep 21 – Oct 18 · Effort: ~25 hrs**

🎯 **Headline deliverable:** A **Fabric Data Agent** over the Gold layer with a 20-question eval set scored, and a 5-slide capstone deck.

| # | Task | Deliverable | Who | Status |
|---|---|---|---|---|
| 6.1 | Stand up **Fabric Data Agent** on Gold star schema with curated descriptions | Working agent | You | ⬜ |
| 6.2 | Build a **20-Q eval set** (not 50 — keep it real) with expected answers | `/ai/evals/eval-set.json` | We co-author | ⬜ |
| 6.3 | Run evals; log accuracy %, capture failure modes | `/ai/evals/results.md` | We analyse together | ⬜ |
| 6.4 | Iterate semantic descriptions to fix top 3 failure modes | Improved accuracy delta | We pair | ⬜ |
| 6.5 | **Capstone deck**: architecture, ADRs, evals, demo, cost (5 slides max) | `/docs/capstone.pptx` | We outline, you finalise | ⬜ |
| 6.6 | **Internal lightning talk** to your team or org (15 min) | Talk delivered + slides committed | **You — this is THE artefact** | ⬜ |
| 6.7 | **Blog post #4** (bonus): "From MCP prototype to Fabric Data Agent" | Published | Bonus | ⬜ |

**If only ONE thing ships:** Task 6.6 — the internal talk. It's the moment leadership sees you in a senior-IC light. The agent itself is the prop.

**Skip without guilt:** Task 6.7 (4th blog) and any optional vector index / Teams wiring. The talk + working agent is plenty.

---

## Buffer (Weeks 21–26 · Oct 19 – Nov 29)

| Activity | Status |
|---|---|
| Catch up on any slipped headline deliverables | ⬜ |
| **DP-700 exam** — book and sit it | ⬜ |
| **Finalise promotion case** — full evidence list, 5-slide deck | ⬜ |
| **Promotion conversation #2** with manager — formal ask with evidence | ⬜ |
| LinkedIn updated with concrete deliverables + blog links | ⬜ |

---

## The Minimum Viable Roadmap (if life truly intervenes)

If you can only do **30% of the above** in 6 months, do exactly these 7 things and you'll still hit ~7.5/10 and have a real promotion case **AND** real optionality:

1. ✅ **Phase 1.7** — Pin Richard down in writing (Week 1).
2. ✅ **Phase 1.8 + 1.9** — One recruiter call + EAP call (Month 1).
3. ✅ **Phase 2.4** — One Gold-layer PySpark SCD2 notebook (committed to GitHub).
4. ✅ **Phase 3.1+3.2** — Mirroring stood up + latency comparison documented.
5. ✅ **Phase 4.2** — One stored proc converted to dbt with one test.
6. ✅ **Phase 5.2+5.3** — One tuned query + cost dashboard shown to manager.
7. ✅ **DP-700** exam passed.

**That's it. 7 things in 26 weeks.** Everything else in this document is upside.

---

## Optionality Track (runs in parallel — independent of the internal title path)

This track exists because the conversation last night made one thing clear: **the internal path is no longer the only path you can afford to bet on.** This isn't disloyalty — it's basic risk management.

| Cadence | Action | Status |
|---|---|---|
| **Once a month** | One conversation with a sponsor-licensed UK employer (recruiter call OR informal coffee with someone at Avanade, Accenture, JPMorgan, HSBC, Google, Amazon, Meta, etc.) | ⬜ |
| **Every 2 months** | Update CV with new artefacts from this roadmap | ⬜ |
| **Quarterly** | Refresh LinkedIn with one new repo / blog post / talk | ⬜ |
| **Always** | Verify any prospective employer on the gov.uk Register of Licensed Sponsors before applying | — |
| **By end of Phase 3 (Aug 2)** | Be in a position to take a real interview if the internal path stalls | ⬜ |

**Recruiters worth a call:** Tenth Revolution Group, Harnham (both specialise in your stack and know UK sponsor employers).

**Live Microsoft UK roles to watch** (as of the conversation):
- Member of Technical Staff, Data Research Engineer — MAI Superintelligence (London)
- Member of Technical Staff, Pretraining Text Data — MAI Superintelligence (London)
- Senior Data Scientist — Industry Solutions Engineering (London, adjacent fit)
- Internal HR Web (SSO) — check weekly for unlisted roles

---

## Definition of "Done" for Each Phase

A phase is Done when:
1. Headline deliverable is committed and visible.
2. ADR (if applicable) is written.
3. Promotion-case doc has 2–3 new bullet points of evidence.
4. One sentence in the Journal.

Don't gold-plate. Move on.

---

## Promotion Case Tracking

Keep `/career/promotion-case.md` *private* (don't push it to a public repo). After each phase, add to it under these headings:

- **What I now own in production** (scope expansion)
- **Measured impact** (CU saved, latency, hours, $)
- **Artefacts** (links to repos, ADRs, blog posts, talks)
- **Stakeholder quotes** (collect them as people say nice things in Teams)
- **Mapping to the SDE job description** (line-by-line evidence)

Target: a 5-slide deck and a 1-pager by **end of Phase 6 (Oct 18)**, presented to your manager in November.

---

## Journal

> Date — Phase — One sentence: what shipped / what blocked / next step

- _2026-05-29 — Phase 0 — Roadmap finalised, calibrated to 5–6 hrs/week. Identified 7-item MVR fallback. Added Optionality Track after a hard conversation surfaced that "it's with Amy" may never have been formally submitted, and the manager framing of "junior" is now in the open. The plan is no longer just a learning plan — it's evidence-gathering for the title case AND a hedge._

---

## Quick Links (fill in as you go)

- GitHub repo: _TBD_
- Sandbox workspace ID: _TBD_
- Lakehouse: _TBD_
- Power BI workspace: _TBD_
- Capacity Metrics report: _TBD_
- Blog (dev.to / Medium handle): _TBD_
- DP-700 exam booking link: _TBD_
- Promotion case doc: _TBD (private)_

---

## A Note on the "Desperate" Feeling

That feeling usually comes from one of three places:

1. **Title vs. work mismatch** — the most common cause. We're attacking that in Week 1 (Task 1.7).
2. **Feeling behind on tech (Spark, dbt)** — real but solvable. Phases 2 and 4 take care of it.
3. **No visible proof of senior-level work** — Phases 6 and the blog/talk track address this directly.

You already have ~85% of what a Senior Data Engineer needs. The next 6 months are about **converting hidden competence into visible evidence**. Pace yourself. One headline deliverable per phase, that's all.

I'll keep this file updated with you. Whenever you finish (or skip) something, tell me and I'll mark it. When you start a new phase, ask me for the first concrete action.

---

*Last updated: 2026-05-29 · Next checkpoint: 2026-06-14 (end of Phase 1)*
