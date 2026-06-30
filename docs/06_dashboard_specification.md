# Dashboard Specification

## Audience
Operations leaders, workforce planners, process-improvement teams, and business analysts.

## Page 1 - Executive overview
- Records analyzed
- Ready within 15 minutes
- Average output rate
- Average rotation score
- Repeated higher-workload share
- Flow-constraint rate

## Page 2 - Workforce readiness
- Readiness-delay distribution
- Average and median
- Shift filter
- Extended-delay exception table

## Page 3 - Activity performance
- Average output rate by activity
- Assignment mix
- Readiness by activity
- Activity-specific benchmark notes

## Page 4 - Workload and rotation
- Rotation score distribution
- Repeated higher-workload pattern by shift and activity
- Worker-group drill-down using synthetic IDs
- Governance warning explaining that indicators are not incident findings

## Page 5 - Operational flow
- Flow-constraint rate by area
- Exception count by area/activity
- Capacity overflow trend
- Irregular-item volume context

## Filters
- Date
- Shift
- Operational area
- Activity
- Synthetic worker group

## Design requirements
- Use neutral labels.
- Avoid employer branding.
- Display dataset disclaimer.
- Show metric definitions through tooltips.
- Keep warning indicators visually distinct from confirmed outcomes.
