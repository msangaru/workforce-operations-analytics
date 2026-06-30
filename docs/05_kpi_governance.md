# KPI Governance Framework

| KPI | Definition | Calculation | Management use | Limitation |
|---|---|---|---|---|
| Readiness delay | Time from shift start to productive assignment | Average/median readiness_delay_min | Identify startup exceptions | Does not explain cause |
| Ready within 15 minutes | Share meeting the readiness threshold | Count(delay <= 15) / records | Shift-start monitoring | Threshold is illustrative |
| Output rate | Output per labor hour | Average output_rate_per_hour | Activity-level performance review | Must be activity-contextual |
| Assignment mix | Share of records by activity | Activity records / total | Workforce distribution | Does not equal staffing need |
| Rotation score | Synthetic rotation-quality score | Average score, distribution | Identify review groups | Not a verified fairness measure |
| Repeated workload pattern | Repeated higher-workload indicator | Average binary flag | Early-warning workload review | Not proof of safety harm |
| Flow-constraint rate | Share of records with flow constraint | Average binary flag | Area-level process monitoring | Does not prove root cause |
| Exception count | Operational exception volume | Average/sum by context | Rework monitoring | Requires item-mix context |
| Capacity overflow | Capacity disruption indicator | Average/sum by area/shift | Capacity review | Synthetic classification |
| Irregular-item volume | Non-standard item volume | Average/sum | Context for exceptions | Not a causal variable alone |

## Governance principles
- One definition per KPI.
- Activity-specific interpretation for productivity.
- Thresholds documented as illustrative until validated.
- Review averages and distributions together.
- Separate warning indicators from confirmed incidents.
- Record management actions to measure follow-through.
