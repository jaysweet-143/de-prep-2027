# Data Engineering Prep 2027

## Project Overview
This repository documents my 4-week preparation for the **Data Engineering Zoomcamp** and builds the data engineering foundation for my **GCTU final-year project**: a personal budgeting and transaction app pipeline. It is built with university students in mind, as well as anyone looking to plan better and stay within budget.

## Architecture & Folder Structure
```text
de-prep-2027/
├── README.md
├── DE_Sandbox.ipynb
└── data/
    ├── raw/
    │   └── transactions_raw.csv
    └── processed/
```

`data/raw/` and `data/processed/` are kept strictly separate so that raw source data is never accidentally altered. Keeping an untouched copy of the raw data ensures the pipeline is reproducible and can always be reprocessed from scratch if transformation logic changes.

## Tools & Environment
* **Budget:** $0 (100% cloud/browser-based)
* **Stack (Week 1):** GitHub, Google Colab, Linux CLI

## Known Data Quality Issues (`transactions_raw.csv`)
Initial read-only inspection via Linux CLI (`wc -l`, `cat`, `head`, `grep`) uncovered the following issues that must be resolved before analytics:

- [ ] **Null Transaction Date (`1007`):** Makes time-based spending analysis inaccurate if included without handling.
- [ ] **Missing Amount (`1003`):** Impossible to determine how much money was spent on this transaction.
- [ ] **Missing Category (`1005`):** Prevents tracking what the money was spent on and whether the user is staying within their budget plan.
- [ ] **Negative Amount (`-25.00` in `1005`):** Ambiguous during analysis (could be a refund, reversal, or data entry error) and requires a clear business rule.
- [ ] **Duplicate Transaction IDs (`1002`):** Causes double-counting and faulty totals since transaction IDs must be unique.
- [ ] **Lowercase Currency (`ghs` in `1006`):** Splits totals into separate groups during aggregation despite representing the same currency as `GHS`.
- [ ] **Mixed Currencies (`USD` in `1004` mixed with `GHS`):** Directly summing `USD` and `GHS` amounts produces wrong financial totals without exchange-rate conversion.
- [ ] **Ambiguous Date Formats (`01/12/2026` vs `2026/12/03`):** Mixes `DD/MM/YYYY` and `YYYY/MM/DD`, making true transaction dates unclear and forcing risky assumptions.
- [ ] **Inconsistent Timestamp Granularity:** Some records include full timestamps (`YYYY-MM-DD HH:MM:SS`) while others only include dates, creating irregular formatting across rows.
