# Exploratory Data Analysis Report

## Dataset overview
- Records: **5,000**
- Synthetic workers: **120**
- Activities: **5**
- Operational areas: **6**

## 1. Workforce readiness
Average readiness delay is **10.0 minutes**, with a median of **10.1 minutes**.  
**84.9%** of records show productive assignment within 15 minutes.

Interpretation: startup performance is generally timely, but the right tail of the distribution supports targeted exception review rather than relying only on an average.

## 2. Output rate by activity
Activity-level averages differ materially:

| Activity | Records | Average output rate |
|---|---:|---:|
| Activity A | 911 | 248.6 |
| Activity B | 1,000 | 215.7 |
| Activity C | 1,032 | 192.3 |
| Activity D | 1,038 | 168.2 |
| Activity E | 1,019 | 143.8 |

Interpretation: output rate should be compared within similar activities. A single universal benchmark risks producing misleading conclusions.

## 3. Assignment mix
The five activities are represented across the dataset, supporting cross-activity analysis. Distribution differences should be interpreted as a labor-planning characteristic, not automatically as an imbalance.

## 4. Allocation rotation
The average allocation-rotation score is **80.0/100**. Repeated higher-workload patterns appear in **45.7%** of records.

Interpretation: the indicator is suitable for early-warning review. It is not a fairness verdict and does not prove a safety issue.

## 5. Operational flow
Overall flow-constraint rate is **11.8%**. Area rates vary, supporting area-level monitoring.

| Area | Records | Flow-constraint rate |
|---|---:|---:|
| Area 1 | 833 | 12.6% |
| Area 2 | 834 | 11.5% |
| Area 3 | 834 | 9.8% |
| Area 4 | 833 | 14.3% |
| Area 5 | 833 | 11.2% |
| Area 6 | 833 | 11.6% |

Interpretation: area-level variation can guide process review and resource balancing, but causation requires additional event-level and operational-context data.

## 6. Exception context
Exception count should be analyzed together with irregular-item volume, capacity overflow, area, activity, and shift. A simple correlation should not be treated as proof of cause.

## Conclusion
The dataset supports a strong descriptive and diagnostic portfolio. It is appropriate for KPI design, operational segmentation, and management decision support, while predictive or causal claims would require validated production data.
