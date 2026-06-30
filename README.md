# Workforce Operations Analytics & Decision Intelligence

![Project cover](assets/project_cover.png)

## Executive overview

This portfolio demonstrates how structured business analytics can translate frontline operational observations into a reproducible decision-support framework.

The project evaluates workforce readiness, output-rate variation, workload distribution, allocation rotation, operational flow constraints, exception patterns, and executive KPI design. It uses a fully synthetic educational dataset and does **not** contain proprietary company data, internal screenshots, real employee information, or confidential operational records.

> **Portfolio principle:** observe the operation, define measurable questions, build a governed dataset, test assumptions, communicate limitations, and convert findings into practical management actions.

## Why this project is distinctive

Many analytics portfolios begin with a convenient public dataset. This project began with a real management question: **How can operational leaders make faster, fairer, safer, and more consistent workforce decisions under changing demand and workflow conditions?**

The public version deliberately abstracts the original business setting:

- Company and site names are removed.
- Activities are represented as **Activity A-E**.
- Operating locations are represented as **Area 1-6**.
- Worker identifiers are synthetic.
- All records are simulated for educational demonstration.

The operational logic remains intact, allowing the project to demonstrate transferable capabilities across logistics, manufacturing, healthcare, retail, field services, and other labor-intensive environments.

## Project scale

| Measure | Recalculated value |
|---|---:|
| Assignment records | 5,000 |
| Synthetic workers | 120 |
| Activities | 5 |
| Operational areas | 6 |
| Average readiness delay | 10.0 minutes |
| Ready within 15 minutes | 84.9% |
| Average output rate | 192.4 units/hour |
| Average rotation score | 80.0/100 |
| Repeated higher-workload pattern | 45.7% |
| Flow-constraint records | 11.8% |

## Analytical lifecycle

1. **Business framing** - converted operational observations into testable business questions.
2. **Data design** - created a synthetic workforce and workflow dataset with controlled fields.
3. **Data curation** - standardized categories, validated values, and engineered analytical indicators.
4. **Exploratory data analysis** - examined distributions, activity-level performance, workload patterns, and flow constraints.
5. **KPI governance** - documented definitions, calculation logic, limitations, and management use.
6. **Visualization** - created reusable charts and a dashboard specification.
7. **Recommendations** - translated findings into operational actions and future analytical enhancements.
8. **Ethical publication** - neutralized the business context and excluded confidential information.

## Key findings from the master dataset

- Workforce readiness is generally timely: **84.9%** of records show productive assignment within 15 minutes.
- Output rates differ materially by activity; a single universal productivity benchmark would be misleading.
- Assignment volumes are broadly distributed across the five neutralized activities.
- The average allocation-rotation score is **80.0/100**, but repeated higher-workload patterns remain visible in **45.7%** of records.
- Flow constraints are not uniform across operational areas, supporting area-level monitoring and targeted intervention.
- Operational exceptions should be interpreted with workload, irregular-item volume, capacity overflow, activity, and area context.

## Management recommendations

- Establish a shift-start readiness KPI with exception review for extended delays.
- Evaluate output performance within activity-specific peer groups rather than using one universal rate.
- Use task-history visibility to support workload balancing and rotation decisions.
- Add area-level flow-constraint monitoring to staffing reviews.
- Pair exception counts with capacity and irregular-item indicators before drawing conclusions.
- Maintain a manager action log so future analyses can measure whether interventions changed outcomes.
- Treat workload-risk indicators as early-warning signals, not as proof of a safety event.

## Repository structure

```text
workforce_operations_analytics_github/
├── README.md
├── LICENSE
├── CITATION.cff
├── requirements.txt
├── data/
│   ├── synthetic_workforce_operations.csv
│   ├── kpi_summary.csv
│   ├── area_summary.csv
│   └── data_dictionary.csv
├── analysis/
│   └── reproduce_analysis.py
├── sql/
│   └── portfolio_queries.sql
├── docs/
│   ├── 01_project_charter.md
│   ├── 02_scope_and_questions.md
│   ├── 03_data_curation.md
│   ├── 04_eda_report.md
│   ├── 05_kpi_governance.md
│   ├── 06_dashboard_specification.md
│   ├── 07_findings_and_recommendations.md
│   ├── 08_limitations_and_future_work.md
│   └── 09_validation_notes.md
├── assets/
│   ├── project_cover.png
│   └── charts/
└── publishing/
    ├── linkedin_project_entry.md
    └── github_upload_steps.md
```

## Visual evidence

### Output rate by activity
![Output rate by activity](assets/charts/01_output_rate_by_activity.png)

### Workforce readiness
![Readiness delay distribution](assets/charts/02_readiness_delay_distribution.png)

### Assignment mix
![Assignment mix](assets/charts/03_assignment_mix.png)

### Flow constraints by area
![Flow constraints by area](assets/charts/04_flow_constraints_by_area.png)

### Allocation rotation
![Rotation score distribution](assets/charts/05_rotation_score_distribution.png)

### Repeated workload patterns
![Repeated workload patterns](assets/charts/06_repeated_high_workload_patterns.png)

### Exceptions and irregular-item volume
![Exception versus irregular volume](assets/charts/07_exception_vs_irregular_volume.png)

## Tools demonstrated

- Excel-based data preparation concepts
- SQL analytical queries
- Python reproducibility
- Tableau/dashboard design principles
- KPI governance
- Exploratory data analysis
- Data visualization
- Executive reporting
- Operational decision intelligence

## How to reproduce

```bash
python -m venv .venv
# Windows
.venv\Scripts\activate
# macOS/Linux
source .venv/bin/activate

pip install -r requirements.txt
python analysis/reproduce_analysis.py
```

## Publication and confidentiality statement

This repository is an independent educational portfolio by **Manohar Sangaru**. It is not sponsored, endorsed, or validated by any employer. The dataset is synthetic and neutralized. Any resemblance to a particular company's internal systems, terminology, thresholds, or records is unintended.

## Author

**Manohar Sangaru**  
Operations & Business Analytics  
Correlation One Data Analytics Program - Honors Graduate
