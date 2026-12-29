# Data Engineering Prep 2027

## Project Overview
This repository documents my 4-week preparation for the **Data Engineering Zoomcamp** and builds the data engineering foundation for my **GCTU final-year project**: a personal budgeting and transaction app pipeline. It is designed with university students in mind, as well as anyone looking to plan better and stay within budget.

* **Environment:** $0 budget, 100% cloud/browser-based (**GitHub**, **Google Colab**, **Linux CLI / Bash**)

## Architecture & Folder Structure
```text
de-prep-2027/
├── README.md
├── .gitignore
├── DE_Sandbox.ipynb               # Day 1: Read-only CLI inspection
├── DE_Week1_Day2_Audit.ipynb      # Day 2: Automated CLI pipes & PR workflow
├── DE_Week1_Day3_Pipeline.ipynb   # Day 3: Fail-loudly ingestion & raw-to-processed filter
├── DE_Week1_Capstone.ipynb        # Week 1 Capstone: Shell script runner & idempotency test
├── scripts/
│   └── run_week1_pipeline.sh      # Automated end-to-end Week 1 CLI pipeline
└── data/
    ├── raw/                       # Immutable source data (never modified in place)
    │   ├── transactions_raw.csv
    │   ├── transactions_week2_raw.csv
    │   ├── momo_transactions_raw.csv
    │   └── transactions_2026-12-23_raw.csv
    └── processed/                 # Filtered/cleaned outputs (gitignored via .gitignore)
```

### Key Architectural Principles
* **Immutable Raw Layer:** `data/raw/` and `data/processed/` are kept strictly separate so raw source data is never accidentally altered. Keeping untouched raw files ensures pipelines are reproducible and can always be reprocessed from scratch.
* **ISO-Date Naming Standard:** New raw batches follow `YYYY-MM-DD` naming (e.g., `transactions_2026-12-23_raw.csv`) instead of ambiguous labels like `week2`, ensuring chronological sorting and zero confusion across teams.
* **Repo Hygiene (`.gitignore`):** Blocks secrets (`*.env`), temporary files (`*.tmp`), and generated processed CSVs (`data/processed/*.csv`) from entering Git history.

## How to Run the Automated Week 1 Pipeline
You can open **`DE_Week1_Capstone.ipynb`** in Google Colab and click **Runtime → Run all**, or run the standalone Bash script directly in a Linux/Colab environment:

```bash
bash scripts/run_week1_pipeline.sh
```

**What the script automates:**
1. **Fail-Loudly Guardrails (`set -e` & `curl -f`):** Stops immediately on HTTP 404 or command errors instead of silently corrupting CSVs.
2. **Idempotent Setup (`mkdir -p`):** Safely creates `data/raw/` and `data/processed/` across repeated runs without errors.
3. **Header-Free CLI Audits (`tail -n +2 | cut | sort | uniq`):** Detects duplicate `txn_id`s, counts currencies, and flags late-arriving records without counting CSV headers.
4. **Defensive Filtering (`grep -v ",TEST,"`):** Removes test transactions into `data/processed/` while keeping `data/raw/` untouched.

## Known Data Quality Issues Identified (Week 1 Audit Log)
CLI auditing across our raw budgeting exports uncovered the following issues to be cleaned in Python/SQL during Weeks 2–3:

- [ ] **Duplicate Primary Keys:** Repeated `txn_id`s (`1002`, `2006`, `2012`, `3004`, `4004`) causing double-counting.
- [ ] **Null & Missing Values:** Missing `amount` (`1003`, `2005`, `3005`, `4005`), missing `category` (`1005`, `2008`), and `NULL` `txn_date` (`1007`, `2010`, `3009`, `4008`).
- [ ] **Currency Formatting & Mixing:** Lowercase (`ghs`), invisible leading/trailing whitespace (`" GHS "`), and mixed currencies (`GHS`, `USD`, `EUR`) that break naive aggregations.
- [ ] **Inconsistent & Ambiguous Dates:** Mixed formats (`DD/MM/YYYY`, `YYYY/MM/DD`, and `YYYY-MM-DD HH:MM:SS`).
- [ ] **Late-Arriving Records:** Prior-month transactions (October/November) arriving inside December exports.
- [ ] **Test & Negative Transactions:** `TEST` channel rows (`0.00` and `55.00`) to filter out, plus negative refunds (e.g., `-50.00` `Bookshop Refund`, `-30.00` `Bolt Refund`) awaiting product-team business rules.
