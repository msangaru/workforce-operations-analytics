-- Workforce Operations Analytics & Decision Intelligence
-- Neutralized synthetic dataset

-- 1. Activity-level output and readiness
SELECT
    activity_assigned,
    COUNT(*) AS assignment_records,
    AVG(output_rate_per_hour) AS avg_output_rate,
    AVG(readiness_delay_min) AS avg_readiness_delay,
    AVG(CASE WHEN readiness_delay_min <= 15 THEN 1.0 ELSE 0.0 END) AS ready_within_15_share
FROM synthetic_workforce_operations
GROUP BY activity_assigned
ORDER BY avg_output_rate DESC;

-- 2. Area-level flow constraints
SELECT
    operational_area,
    COUNT(*) AS records,
    AVG(flow_constraint_flag * 1.0) AS flow_constraint_rate,
    AVG(exception_count) AS avg_exception_count,
    AVG(capacity_overflow_count) AS avg_capacity_overflow,
    AVG(irregular_item_volume) AS avg_irregular_item_volume
FROM synthetic_workforce_operations
GROUP BY operational_area
ORDER BY flow_constraint_rate DESC;

-- 3. Repeated higher-workload patterns
SELECT
    shift,
    activity_assigned,
    COUNT(*) AS records,
    AVG(repeated_high_workload_pattern * 1.0) AS repeated_pattern_rate,
    AVG(allocation_rotation_score) AS avg_rotation_score
FROM synthetic_workforce_operations
GROUP BY shift, activity_assigned
ORDER BY repeated_pattern_rate DESC;

-- 4. Readiness-delay bands
SELECT
    CASE
        WHEN readiness_delay_min <= 5 THEN '0-5'
        WHEN readiness_delay_min <= 10 THEN '6-10'
        WHEN readiness_delay_min <= 15 THEN '11-15'
        WHEN readiness_delay_min <= 20 THEN '16-20'
        WHEN readiness_delay_min <= 30 THEN '21-30'
        ELSE '31+'
    END AS readiness_band,
    COUNT(*) AS assignment_records,
    AVG(output_rate_per_hour) AS avg_output_rate
FROM synthetic_workforce_operations
GROUP BY readiness_band
ORDER BY MIN(readiness_delay_min);

-- 5. Contextual exception analysis
SELECT
    operational_area,
    activity_assigned,
    AVG(exception_count) AS avg_exception_count,
    AVG(irregular_item_volume) AS avg_irregular_volume,
    AVG(capacity_overflow_count) AS avg_overflow_count,
    AVG(flow_constraint_flag * 1.0) AS flow_constraint_rate
FROM synthetic_workforce_operations
GROUP BY operational_area, activity_assigned
ORDER BY flow_constraint_rate DESC, avg_exception_count DESC;
