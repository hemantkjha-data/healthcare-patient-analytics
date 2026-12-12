# Healthcare Patient Analytics
> Hospital operations analysis — readmissions, length of stay and treatment cost by department (SQL).

## Overview
A 3,000-admission hospital dataset (2024–2025) is analysed to find which departments patients keep returning to, what drives long stays, and where bills concentrate. The goal is a practical operations view a hospital administrator can act on: follow up high-risk discharges, plan beds by department, and watch high-cost cases.

## Business Questions
1. Which department has the highest 30-day readmission rate?
2. How do length of stay and average bill vary by department?
3. Does readmission rise with age and comorbidity count?
4. What is the insurance mix, and where are high-cost cases concentrated?

## Dataset
Synthetic dataset generated for portfolio purposes (3,000 rows, `data/patients.csv`) — departments, diagnoses, age, comorbidities, length of stay, treatment cost (INR), insurance type, 30-day readmission and outcome. It is **not** real hospital data.

## Tools Used
SQLite (SQL), Python (stdlib `sqlite3`/`csv` for the query runner), HTML + Chart.js dashboard.

## Key Findings
- Overall 30-day readmission is **16.6%** across 3,000 admissions; Neurology has the highest departmental rate at 23.9%.
- Patients aged 60+ are readmitted at 21.7% vs 14.3% for younger patients — discharge follow-up should be age-prioritised.
- Orthopedics keeps patients longest on average (6.6 days), which drives bed occupancy even where daily cost is moderate.
- Total treatment cost in the dataset is ₹26.08 Cr; cash-paying patients are 29% of admissions (872 patients) — a billing/insurance-coverage risk segment.
- Readmission rises steadily with comorbidity count (see Q6) — a simple comorbidity flag at discharge can trigger a follow-up call protocol.

## SQL Approach
- Department summary: patients, avg LOS, avg bill, readmission % (Q1)
- Readmission by age band using CASE buckets (Q2)
- Monthly admissions trend for 2025 with strftime (Q3)
- Insurance mix with share of patients (Q4)
- High-cost cases above 2x average bill, by department (Q5)
- Readmission and LOS by comorbidity count (Q6)
- Outcome breakdown (Q7)

## Repository Structure
- `README.md` — this file
- `data/patients.csv` — 3,000 admissions
- `data/data.db` — SQLite database built from the CSV
- `sql/queries.sql` — 7 analysis queries
- `sql/run_queries.py` — loads CSVs into SQLite and runs the queries
- `dashboard/index.html` — interactive dashboard
- `dashboard/agg_data.json` — aggregates behind the dashboard

## How to Run
From the repo root: `python3 sql/run_queries.py` (no extra packages needed), or open `dashboard/index.html` in a browser.

## Recommendations
1. Discharge follow-up calls for 60+ and 2+ comorbidity patients in Neurology.
2. Bed planning by department using average LOS, not just admission counts.
3. Pre-authorisation review for departments with the most high-cost cases.
