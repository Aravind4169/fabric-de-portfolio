"""Generate DataEngineer_Roadmap.xlsx with checkboxes (TRUE/FALSE), timeline, and progress dashboard."""
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.worksheet.datavalidation import DataValidation
from openpyxl.formatting.rule import CellIsRule, FormulaRule
from openpyxl.utils import get_column_letter
from datetime import date

OUT = r"c:\Users\arbathula\Documents\DataEngineer_Roadmap.xlsx"

# ---------- Styling helpers ----------
HEADER_FILL = PatternFill("solid", fgColor="1F3864")
HEADER_FONT = Font(bold=True, color="FFFFFF", size=11)
PHASE_FILL = PatternFill("solid", fgColor="2E75B6")
PHASE_FONT = Font(bold=True, color="FFFFFF", size=12)
HEADLINE_FILL = PatternFill("solid", fgColor="FFF2CC")
MVR_FILL = PatternFill("solid", fgColor="E2EFDA")
DONE_FILL = PatternFill("solid", fgColor="C6EFCE")
THIN = Side(border_style="thin", color="BFBFBF")
BORDER = Border(left=THIN, right=THIN, top=THIN, bottom=THIN)
WRAP = Alignment(wrap_text=True, vertical="top")
CENTER = Alignment(horizontal="center", vertical="center")

wb = Workbook()

# ============================================================
# Sheet 1: Tasks (with checkboxes)
# ============================================================
ws = wb.active
ws.title = "Tasks"

headers = ["Phase", "#", "Task", "Deliverable", "Owner",
           "Start", "Due", "Headline?", "MVR?", "Done", "Notes"]
ws.append(headers)
for col_idx, _ in enumerate(headers, 1):
    c = ws.cell(row=1, column=col_idx)
    c.fill = HEADER_FILL
    c.font = HEADER_FONT
    c.alignment = CENTER
    c.border = BORDER

# Rows: (phase, num, task, deliverable, owner, start, due, headline, mvr)
tasks = [
    # Phase 1 — Foundation & Promotion Case
    ("P1 Foundation", "1.1",
     "Create GitHub repo `fabric-de-portfolio` (public, MIT licence)",
     "Repo + README", "You",
     date(2026, 6, 1), date(2026, 6, 7), False, False),
    ("P1 Foundation", "1.2",
     "Pick ONE D365 entity to follow through Phases 2–6",
     "Entity name in README", "You",
     date(2026, 6, 1), date(2026, 6, 7), False, False),
    ("P1 Foundation", "1.3",
     "Warehouse inventory: schemas, top 20 tables, current SCD patterns",
     "/docs/warehouse-inventory.md", "We together",
     date(2026, 6, 1), date(2026, 6, 14), False, False),
    ("P1 Foundation", "1.4",
     "Tooling: VS Code, Python 3.11, uv, az, fabric-cli",
     "Verified versions", "You",
     date(2026, 6, 1), date(2026, 6, 7), False, False),
    ("P1 Foundation", "1.5",
     "ADR-0001 'Adopt medallion lakehouse beside D365 warehouse'",
     "/docs/adr/0001-*.md", "We draft together",
     date(2026, 6, 8), date(2026, 6, 14), False, False),
    ("P1 Foundation", "1.6",
     "Promotion case doc started (private) — scope, impact, gap evidence",
     "/career/promotion-case.md", "I interview, you commit",
     date(2026, 6, 1), date(2026, 6, 14), False, False),
    ("P1 Foundation", "1.7",
     "Pin Richard down IN WRITING — confirm what was submitted to Amy, when, decision date",
     "Email sent + reply saved", "You — this week",
     date(2026, 6, 1), date(2026, 6, 7), True, True),
    ("P1 Foundation", "1.8",
     "One recruiter call (Tenth Revolution or Harnham) — 30 min, no CV",
     "/career/market-research.md", "You — this month",
     date(2026, 6, 1), date(2026, 6, 30), False, True),
    ("P1 Foundation", "1.9",
     "Call EAP for free, confidential financial counselling",
     "Done (no artefact)", "You — this week",
     date(2026, 6, 1), date(2026, 6, 7), False, True),
    ("P1 Foundation", "1.10",
     "Check CARES Employee Relief Fund eligibility",
     "Application submitted if eligible", "You — this week",
     date(2026, 6, 1), date(2026, 6, 7), False, False),

    # Phase 2 — PySpark + Delta + Medallion
    ("P2 PySpark/Delta", "2.1",
     "Create Lakehouse lh_d365_medallion_dev in sandbox workspace",
     "Lakehouse exists", "You",
     date(2026, 6, 15), date(2026, 6, 21), False, False),
    ("P2 PySpark/Delta", "2.2",
     "Bronze ingestion (PySpark, schema-on-read, raw Delta)",
     "01_bronze.ipynb", "We pair-program",
     date(2026, 6, 15), date(2026, 6, 28), False, False),
    ("P2 PySpark/Delta", "2.3",
     "Silver: typed, deduplicated, cleansed Delta",
     "02_silver.ipynb", "We pair-program",
     date(2026, 6, 22), date(2026, 7, 5), False, False),
    ("P2 PySpark/Delta", "2.4",
     "Gold: 1 fact + 2 dims (star), hash-based SCD2 in PySpark",
     "03_gold.ipynb", "We pair-program",
     date(2026, 6, 29), date(2026, 7, 12), True, True),
    ("P2 PySpark/Delta", "2.5",
     "Apply OPTIMIZE/VACUUM/ZORDER/V-Order — note before/after",
     "Short benchmark log", "You run, I interpret",
     date(2026, 7, 6), date(2026, 7, 12), False, False),
    ("P2 PySpark/Delta", "2.6",
     "Power BI Direct Lake report on Gold",
     ".pbix + screenshot", "You",
     date(2026, 7, 6), date(2026, 7, 12), False, False),
    ("P2 PySpark/Delta", "2.7",
     "ADR-0002 'Warehouse vs Lakehouse for entity X'",
     "/docs/adr/0002-*.md", "We draft together",
     date(2026, 7, 6), date(2026, 7, 12), False, False),
    ("P2 PySpark/Delta", "2.8",
     "Blog post #1: 'Hash-based SCD2 in PySpark on Fabric'",
     "Published on dev.to or Medium", "I outline, you write",
     date(2026, 7, 6), date(2026, 7, 12), False, False),

    # Phase 3 — Streaming & Mirroring
    ("P3 Streaming/Mirror", "3.1",
     "Stand up a Mirrored Database (Azure SQL or Fabric SQL DB source)",
     "Mirrored DB visible", "You",
     date(2026, 7, 13), date(2026, 7, 19), False, True),
    ("P3 Streaming/Mirror", "3.2",
     "Latency + freshness comparison: ADF batch vs Mirroring",
     "/docs/mirroring-vs-adf.md with numbers", "We analyse together",
     date(2026, 7, 20), date(2026, 7, 26), True, True),
    ("P3 Streaming/Mirror", "3.3",
     "Eventstream demo: source → KQL Eventhouse → Activator alert",
     "Working alert (screenshot)", "You build, I help with KQL",
     date(2026, 7, 20), date(2026, 8, 2), False, False),
    ("P3 Streaming/Mirror", "3.4",
     "ADR-0003 'Mirroring vs ADF CDC for entity X'",
     "/docs/adr/0003-*.md", "We draft together",
     date(2026, 7, 27), date(2026, 8, 2), False, False),
    ("P3 Streaming/Mirror", "3.5",
     "Blog post #2: 'Mirroring vs ADF CDC — when each wins'",
     "Published", "I outline, you write",
     date(2026, 7, 27), date(2026, 8, 2), False, False),

    # Phase 4 — dbt-fabric, Tests, CI/CD
    ("P4 dbt/Tests/CI-CD", "4.1",
     "Install dbt-fabric, scaffold project against D365_CC_Unified_Warehouse_Dev",
     "/dbt/ folder", "You set up, I troubleshoot",
     date(2026, 8, 3), date(2026, 8, 9), False, False),
    ("P4 dbt/Tests/CI-CD", "4.2",
     "Convert ONE stored proc → dbt model with unique/not_null tests",
     "Model + green dbt test output", "We pair line-by-line",
     date(2026, 8, 10), date(2026, 8, 23), True, True),
    ("P4 dbt/Tests/CI-CD", "4.3",
     "Adopt fabric-cicd — deploy one notebook + lakehouse dev→test",
     "Working YAML pipeline", "We build together",
     date(2026, 8, 17), date(2026, 8, 30), False, False),
    ("P4 dbt/Tests/CI-CD", "4.4",
     "Great Expectations suite on the Silver table from Phase 2",
     "Validation report", "We pair",
     date(2026, 8, 24), date(2026, 8, 30), False, False),
    ("P4 dbt/Tests/CI-CD", "4.5",
     "ADR-0004 'dbt-fabric vs stored procs for Gold'",
     "/docs/adr/0004-*.md", "We draft together",
     date(2026, 8, 24), date(2026, 8, 30), False, False),
    ("P4 dbt/Tests/CI-CD", "4.6",
     "(Bonus) Blog post #3: 'Migrating Fabric stored procs to dbt'",
     "Published", "Bonus",
     date(2026, 8, 24), date(2026, 8, 30), False, False),

    # Phase 5 — Cost & Performance
    ("P5 Cost/Perf", "5.1",
     "Install Fabric Capacity Metrics app; build 1-page CU-by-item view",
     "Power BI page screenshot", "You",
     date(2026, 8, 31), date(2026, 9, 6), False, False),
    ("P5 Cost/Perf", "5.2",
     "Tune one slow stored proc — capture plans + timings before/after",
     "/docs/tuning-case-study.md", "We pair on plan analysis",
     date(2026, 9, 7), date(2026, 9, 20), True, True),
    ("P5 Cost/Perf", "5.3",
     "Share the CU dashboard with your manager (informal)",
     "Done", "You",
     date(2026, 9, 14), date(2026, 9, 20), False, True),
    ("P5 Cost/Perf", "5.4",
     "ADR-0005 'Distribution & partitioning strategy for FactX'",
     "/docs/adr/0005-*.md", "We draft together",
     date(2026, 9, 14), date(2026, 9, 20), False, False),
    ("P5 Cost/Perf", "5.5",
     "(Bonus) Purview lineage screenshot on one pipeline",
     "Image in repo", "Bonus",
     date(2026, 9, 14), date(2026, 9, 20), False, False),

    # Phase 6 — AI Agent + Capstone
    ("P6 AI Agent", "6.1",
     "Stand up Fabric Data Agent on Gold star schema with curated descriptions",
     "Working agent", "You",
     date(2026, 9, 21), date(2026, 9, 27), False, False),
    ("P6 AI Agent", "6.2",
     "Build a 20-Q eval set with expected answers",
     "/ai/evals/eval-set.json", "We co-author",
     date(2026, 9, 21), date(2026, 10, 4), False, False),
    ("P6 AI Agent", "6.3",
     "Run evals; log accuracy %, capture failure modes",
     "/ai/evals/results.md", "We analyse together",
     date(2026, 9, 28), date(2026, 10, 11), False, False),
    ("P6 AI Agent", "6.4",
     "Iterate semantic descriptions to fix top 3 failure modes",
     "Improved accuracy delta", "We pair",
     date(2026, 10, 5), date(2026, 10, 11), False, False),
    ("P6 AI Agent", "6.5",
     "Capstone deck: architecture, ADRs, evals, demo, cost (5 slides max)",
     "/docs/capstone.pptx", "We outline, you finalise",
     date(2026, 10, 12), date(2026, 10, 18), True, False),
    ("P6 AI Agent", "6.6",
     "Internal lightning talk to your team or org (15 min)",
     "Talk delivered + slides committed", "You",
     date(2026, 10, 12), date(2026, 10, 18), False, False),
    ("P6 AI Agent", "6.7",
     "(Bonus) Blog post #4: 'From MCP prototype to Fabric Data Agent'",
     "Published", "Bonus",
     date(2026, 10, 12), date(2026, 10, 18), False, False),

    # Buffer
    ("Buffer/Wrap-up", "B.1",
     "Catch up on any slipped headline deliverables",
     "—", "You",
     date(2026, 10, 19), date(2026, 11, 29), False, False),
    ("Buffer/Wrap-up", "B.2",
     "DP-700 exam — book and sit it",
     "Pass certificate", "You",
     date(2026, 10, 19), date(2026, 11, 15), False, True),
    ("Buffer/Wrap-up", "B.3",
     "Finalise promotion case — full evidence list, 5-slide deck",
     "/career/promotion-deck.pptx", "We together",
     date(2026, 10, 19), date(2026, 11, 22), False, False),
    ("Buffer/Wrap-up", "B.4",
     "Promotion conversation #2 with manager — formal ask with evidence",
     "Meeting held + notes", "You",
     date(2026, 11, 1), date(2026, 11, 29), False, False),
    ("Buffer/Wrap-up", "B.5",
     "LinkedIn updated with concrete deliverables + blog links",
     "Profile live", "You",
     date(2026, 11, 15), date(2026, 11, 29), False, False),

    # Optionality Track (parallel)
    ("Optionality", "O.1",
     "Monthly: one sponsor-licensed UK employer conversation (recruiter/coffee)",
     "Log entry per month", "You — monthly",
     date(2026, 6, 1), date(2026, 11, 29), False, True),
    ("Optionality", "O.2",
     "Every 2 months: update CV with new artefacts",
     "Updated CV", "You",
     date(2026, 8, 1), date(2026, 11, 29), False, False),
    ("Optionality", "O.3",
     "Quarterly: refresh LinkedIn with one new repo/blog/talk",
     "LinkedIn post", "You",
     date(2026, 9, 1), date(2026, 11, 29), False, False),
    ("Optionality", "O.4",
     "Always verify employers on gov.uk Register of Licensed Sponsors before applying",
     "—", "You",
     date(2026, 6, 1), date(2026, 11, 29), False, False),
]

start_row = 2
for i, (phase, num, task, deliverable, owner, start, due, headline, mvr) in enumerate(tasks):
    r = start_row + i
    ws.cell(row=r, column=1, value=phase)
    ws.cell(row=r, column=2, value=num)
    ws.cell(row=r, column=3, value=task)
    ws.cell(row=r, column=4, value=deliverable)
    ws.cell(row=r, column=5, value=owner)
    ws.cell(row=r, column=6, value=start)
    ws.cell(row=r, column=7, value=due)
    ws.cell(row=r, column=8, value="YES" if headline else "")
    ws.cell(row=r, column=9, value="YES" if mvr else "")
    ws.cell(row=r, column=10, value=False)  # checkbox column
    ws.cell(row=r, column=11, value="")     # notes
    # Formatting
    for col in range(1, 12):
        cell = ws.cell(row=r, column=col)
        cell.border = BORDER
        cell.alignment = WRAP
    ws.cell(row=r, column=6).number_format = "yyyy-mm-dd"
    ws.cell(row=r, column=7).number_format = "yyyy-mm-dd"
    ws.cell(row=r, column=10).alignment = CENTER
    if headline:
        ws.cell(row=r, column=3).fill = HEADLINE_FILL
    if mvr:
        ws.cell(row=r, column=2).fill = MVR_FILL

# Column widths
widths = {"A": 18, "B": 6, "C": 55, "D": 35, "E": 22,
          "F": 12, "G": 12, "H": 10, "I": 8, "J": 8, "K": 30}
for col, w in widths.items():
    ws.column_dimensions[col].width = w
ws.row_dimensions[1].height = 22

# Data validation on "Done" column (TRUE/FALSE renders as checkbox in Excel 365)
dv = DataValidation(type="list", formula1='"TRUE,FALSE"', allow_blank=False)
dv.add(f"J2:J{start_row + len(tasks) - 1}")
ws.add_data_validation(dv)

# Conditional formatting: green fill when Done = TRUE
green = PatternFill("solid", fgColor="C6EFCE")
ws.conditional_formatting.add(
    f"A2:K{start_row + len(tasks) - 1}",
    FormulaRule(formula=["$J2=TRUE"], stopIfTrue=False, fill=green),
)

# Freeze top row
ws.freeze_panes = "A2"
ws.auto_filter.ref = f"A1:K{start_row + len(tasks) - 1}"

last_row = start_row + len(tasks) - 1

# ============================================================
# Sheet 2: Dashboard
# ============================================================
dash = wb.create_sheet("Dashboard")
dash["A1"] = "Senior DE Roadmap — Progress Dashboard"
dash["A1"].font = Font(bold=True, size=16, color="1F3864")
dash.merge_cells("A1:E1")

dash["A3"] = "Aravindnath Tagore B"
dash["A4"] = "Start: 2026-06-01  •  Target: 2026-11-29  •  Effort: 5–6 hrs/week"
dash["A3"].font = Font(bold=True)

# Summary block
rows = [
    ("Overall progress",
     f'=COUNTIF(Tasks!J2:J{last_row},TRUE)&"/"&COUNTA(Tasks!J2:J{last_row})&" tasks done"'),
    ("Percent complete",
     f'=COUNTIF(Tasks!J2:J{last_row},TRUE)/COUNTA(Tasks!J2:J{last_row})'),
    ("Headline deliverables done",
     f'=COUNTIFS(Tasks!H2:H{last_row},"YES",Tasks!J2:J{last_row},TRUE)&"/"&COUNTIF(Tasks!H2:H{last_row},"YES")'),
    ("MVR (Minimum Viable Roadmap) done",
     f'=COUNTIFS(Tasks!I2:I{last_row},"YES",Tasks!J2:J{last_row},TRUE)&"/"&COUNTIF(Tasks!I2:I{last_row},"YES")'),
    ("Overdue tasks (not done, past due)",
     f'=SUMPRODUCT((Tasks!J2:J{last_row}=FALSE)*(Tasks!G2:G{last_row}<TODAY()))'),
    ("Due in next 14 days (not done)",
     f'=SUMPRODUCT((Tasks!J2:J{last_row}=FALSE)*(Tasks!G2:G{last_row}>=TODAY())*(Tasks!G2:G{last_row}<=TODAY()+14))'),
]
for i, (label, formula) in enumerate(rows, start=6):
    dash.cell(row=i, column=1, value=label).font = Font(bold=True)
    c = dash.cell(row=i, column=2, value=formula)
    c.border = BORDER
    if "Percent" in label:
        c.number_format = "0%"

# Per-phase progress table
dash["A14"] = "Per-Phase Progress"
dash["A14"].font = Font(bold=True, size=13, color="1F3864")
headers2 = ["Phase", "Done", "Total", "% Complete"]
for col_idx, h in enumerate(headers2, 1):
    c = dash.cell(row=15, column=col_idx, value=h)
    c.fill = HEADER_FILL
    c.font = HEADER_FONT
    c.alignment = CENTER
    c.border = BORDER

phases = ["P1 Foundation", "P2 PySpark/Delta", "P3 Streaming/Mirror",
          "P4 dbt/Tests/CI-CD", "P5 Cost/Perf", "P6 AI Agent",
          "Buffer/Wrap-up", "Optionality"]
for i, ph in enumerate(phases, start=16):
    dash.cell(row=i, column=1, value=ph).border = BORDER
    dash.cell(row=i, column=2,
              value=f'=COUNTIFS(Tasks!A2:A{last_row},A{i},Tasks!J2:J{last_row},TRUE)').border = BORDER
    dash.cell(row=i, column=3,
              value=f'=COUNTIF(Tasks!A2:A{last_row},A{i})').border = BORDER
    pct = dash.cell(row=i, column=4,
                    value=f'=IFERROR(B{i}/C{i},0)')
    pct.number_format = "0%"
    pct.border = BORDER

# Data bar on % complete
from openpyxl.formatting.rule import DataBarRule
dash.conditional_formatting.add(
    f"D16:D{15 + len(phases)}",
    DataBarRule(start_type="num", start_value=0,
                end_type="num", end_value=1,
                color="2E75B6"),
)

# Column widths
for col, w in {"A": 38, "B": 14, "C": 10, "D": 14, "E": 12}.items():
    dash.column_dimensions[col].width = w

# ============================================================
# Sheet 3: Timeline (Gantt-style)
# ============================================================
tl = wb.create_sheet("Timeline")
tl["A1"] = "6-Month Timeline (Gantt View)"
tl["A1"].font = Font(bold=True, size=16, color="1F3864")
tl.merge_cells("A1:Z1")

# Header row: weeks
phases_tl = [
    ("Phase 1 — Foundation & Promo Case",   date(2026, 6, 1),  date(2026, 6, 14), "2E75B6"),
    ("Phase 2 — PySpark + Delta + Medallion", date(2026, 6, 15), date(2026, 7, 12), "548235"),
    ("Phase 3 — Streaming & Mirroring",      date(2026, 7, 13), date(2026, 8, 2),  "BF8F00"),
    ("Phase 4 — dbt-fabric + Tests + CI/CD", date(2026, 8, 3),  date(2026, 8, 30), "C00000"),
    ("Phase 5 — Cost & Performance",         date(2026, 8, 31), date(2026, 9, 20), "7030A0"),
    ("Phase 6 — AI Agent + Capstone",        date(2026, 9, 21), date(2026, 10, 18), "1F4E79"),
    ("Buffer — Catch-up + Promo Deck",       date(2026, 10, 19), date(2026, 11, 29), "595959"),
    ("Cert — DP-700 study + exam",           date(2026, 8, 1),  date(2026, 9, 30), "00B050"),
    ("Optionality — runs in parallel",       date(2026, 6, 1),  date(2026, 11, 29), "ED7D31"),
]

# Build week headers (Mondays from Jun 1 2026 to Nov 30 2026)
from datetime import timedelta
start_d = date(2026, 6, 1)  # Monday
end_d = date(2026, 11, 30)
weeks = []
d = start_d
while d <= end_d:
    weeks.append(d)
    d += timedelta(days=7)

tl.cell(row=3, column=1, value="Track / Phase").fill = HEADER_FILL
tl.cell(row=3, column=1).font = HEADER_FONT
tl.cell(row=3, column=1).alignment = CENTER
tl.cell(row=3, column=1).border = BORDER

for i, wk in enumerate(weeks, start=2):
    c = tl.cell(row=3, column=i, value=wk.strftime("%d-%b"))
    c.fill = HEADER_FILL
    c.font = HEADER_FONT
    c.alignment = CENTER
    c.border = BORDER
    tl.column_dimensions[get_column_letter(i)].width = 7

tl.column_dimensions["A"].width = 38

# Phase bars
for i, (name, s, e, color) in enumerate(phases_tl, start=4):
    tl.cell(row=i, column=1, value=name).font = Font(bold=True)
    tl.cell(row=i, column=1).border = BORDER
    fill = PatternFill("solid", fgColor=color)
    for j, wk in enumerate(weeks, start=2):
        wk_end = wk + timedelta(days=6)
        if not (wk_end < s or wk > e):
            cell = tl.cell(row=i, column=j, value="")
            cell.fill = fill
        tl.cell(row=i, column=j).border = BORDER

tl.freeze_panes = "B4"

# Legend
tl.cell(row=15, column=1, value="Legend").font = Font(bold=True, size=12)
legend = [
    ("Phase block — sequential", "2E75B6"),
    ("Cert track — parallel",    "00B050"),
    ("Optionality — parallel",   "ED7D31"),
    ("Buffer — wrap-up",         "595959"),
]
for i, (label, color) in enumerate(legend, start=16):
    tl.cell(row=i, column=1, value=label)
    tl.cell(row=i, column=2).fill = PatternFill("solid", fgColor=color)

# ============================================================
# Sheet 4: Strategic Goals & MVR
# ============================================================
goals = wb.create_sheet("Goals & MVR")
goals["A1"] = "Strategic Goals & Minimum Viable Roadmap"
goals["A1"].font = Font(bold=True, size=16, color="1F3864")
goals.merge_cells("A1:C1")

goals["A3"] = "Three Strategic Goals"
goals["A3"].font = Font(bold=True, size=13, color="1F3864")
strat = [
    ("1", "Title + level corrected internally (BA L58 → Senior Data Engineer) — backed by written evidence, with confirmed submission + decision date."),
    ("2", "3 real technical gaps closed: PySpark/Python, streaming/Mirroring, dbt-fabric + testing. (Python is the gap you've named — first priority Phase 2.)"),
    ("3", "Optionality is real, not theoretical — at least one warm external conversation per month with a sponsor-licensed UK employer."),
]
for i, (n, txt) in enumerate(strat, start=4):
    goals.cell(row=i, column=1, value=n).font = Font(bold=True)
    goals.cell(row=i, column=2, value=txt).alignment = WRAP

goals["A9"] = "Minimum Viable Roadmap (7 things in 26 weeks)"
goals["A9"].font = Font(bold=True, size=13, color="1F3864")
mvr = [
    ("Phase 1.7",  "Pin Richard down in writing (Week 1)"),
    ("Phase 1.8 + 1.9", "One recruiter call + EAP call (Month 1)"),
    ("Phase 2.4",  "One Gold-layer PySpark SCD2 notebook (GitHub)"),
    ("Phase 3.1+3.2", "Mirroring stood up + latency comparison documented"),
    ("Phase 4.2",  "One stored proc converted to dbt with one test"),
    ("Phase 5.2+5.3", "One tuned query + cost dashboard shown to manager"),
    ("DP-700",     "Exam passed"),
]
for i, (n, txt) in enumerate(mvr, start=10):
    goals.cell(row=i, column=1, value=n).font = Font(bold=True)
    goals.cell(row=i, column=2, value=txt).alignment = WRAP

goals["A19"] = "Context note"
goals["A19"].font = Font(bold=True, size=12, color="C00000")
goals.cell(row=20, column=1,
           value=("This roadmap sits inside a real situation — title mismatch at L58, "
                  "salary stagnation, a 6-month 'it's with Amy' that may never have actually been submitted, "
                  "and a manager comment ('junior') that revealed the internal framing. "
                  "The roadmap is no longer just a learning plan; it's evidence-gathering for the title case "
                  "AND a hedge against the internal path stalling further. Both paths run in parallel.")
           ).alignment = WRAP
goals.merge_cells("A20:C24")

goals.column_dimensions["A"].width = 16
goals.column_dimensions["B"].width = 90
goals.column_dimensions["C"].width = 4

# ============================================================
# Sheet 5: Journal
# ============================================================
jrn = wb.create_sheet("Journal")
jrn.append(["Date", "Phase", "What shipped / What blocked / Next step"])
for c_idx in range(1, 4):
    c = jrn.cell(row=1, column=c_idx)
    c.fill = HEADER_FILL
    c.font = HEADER_FONT
    c.alignment = CENTER
jrn.append([date(2026, 5, 29), "Phase 0",
            "Roadmap finalised, calibrated to 5–6 hrs/week. Identified 7-item MVR fallback. "
            "Added Optionality Track after a hard conversation surfaced that 'it's with Amy' may never have been formally submitted, "
            "and the manager framing of 'junior' is now in the open."])
jrn.cell(row=2, column=1).number_format = "yyyy-mm-dd"

# Pre-create empty journal rows
for r in range(3, 60):
    jrn.cell(row=r, column=1).number_format = "yyyy-mm-dd"
    for col in range(1, 4):
        jrn.cell(row=r, column=col).border = BORDER
        jrn.cell(row=r, column=col).alignment = WRAP

jrn.column_dimensions["A"].width = 14
jrn.column_dimensions["B"].width = 22
jrn.column_dimensions["C"].width = 110
jrn.freeze_panes = "A2"

# Make Dashboard the first sheet visible
wb.active = wb.sheetnames.index("Dashboard")

wb.save(OUT)
print(f"Saved: {OUT}")
