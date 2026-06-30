# Data Curation and Feature Engineering

## Source approach
The public dataset is a fully neutralized synthetic educational dataset. Company names, site references, operational labels, and personal identifiers are not included.

## Public analytical model
| Analytical concept | Public representation |
|---|---|
| Workforce entity | Synthetic worker ID |
| Functional work category | Activity A-E |
| Operating location | Area 1-6 |
| Shift-start deployment | Workforce readiness delay |
| Productivity measurement | Output rate per hour |
| Workload classification | Higher-workload flag |
| Repeated workload exposure | Repeated higher-workload pattern |
| Operational rework | Exception count |
| Capacity pressure | Capacity overflow count |
| Non-standard volume | Irregular-item volume |
| Workflow disruption | Flow-constraint flag |

## Curation controls
- Confirmed 5,000 records and 120 synthetic workers.
- Standardized activity and area labels.
- Converted numeric fields to consistent types.
- Rounded display values while preserving analytical meaning.
- Checked readiness delays for valid non-negative values.
- Checked activity durations and output fields for valid ranges.
- Recalculated KPI values directly from the master dataset.
- Excluded employer branding, internal terminology, and confidential information.

## Engineered indicators
- Ready within 15 minutes
- Activity-level average output rate
- Repeated higher-workload pattern share
- Area-level flow-constraint rate
- Exception and irregular-volume relationship
- Allocation rotation score distribution
