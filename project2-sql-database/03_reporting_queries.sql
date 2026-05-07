-- ============================================================
-- Project 2: Municipal Service Request — Reporting Queries
-- 12 analytical queries for operations, management, and KPIs
-- ============================================================

-- ============================================================
-- QUERY 1: Open Requests by Department
-- Shows workload per department for open/in-progress requests
-- ============================================================
SELECT
    d.department_name,
    COUNT(sr.request_id)                            AS total_open,
    SUM(CASE WHEN sr.priority = 'CRITICAL' THEN 1 ELSE 0 END) AS critical_count,
    SUM(CASE WHEN sr.priority = 'HIGH'     THEN 1 ELSE 0 END) AS high_count,
    SUM(CASE WHEN sr.priority = 'MEDIUM'   THEN 1 ELSE 0 END) AS medium_count,
    SUM(CASE WHEN sr.priority = 'LOW'      THEN 1 ELSE 0 END) AS low_count
FROM service_requests sr
JOIN departments d ON sr.department_id = d.department_id
WHERE sr.status IN ('OPEN', 'IN_PROGRESS', 'ON_HOLD')
GROUP BY d.department_id, d.department_name
ORDER BY total_open DESC;


-- ============================================================
-- QUERY 2: High-Priority Open Requests (CRITICAL or HIGH)
-- Used for daily triage/standup review
-- ============================================================
SELECT
    sr.request_id,
    sr.title,
    sr.issue_type,
    sr.priority,
    sr.status,
    sr.ward,
    sr.address,
    d.department_name,
    sr.created_at,
    DATEDIFF(CURDATE(), DATE(sr.created_at))        AS days_open
FROM service_requests sr
LEFT JOIN departments d ON sr.department_id = d.department_id
WHERE sr.priority IN ('CRITICAL', 'HIGH')
  AND sr.status IN ('OPEN', 'IN_PROGRESS', 'ON_HOLD')
ORDER BY sr.priority DESC, sr.created_at ASC;


-- ============================================================
-- QUERY 3: Average Resolution Time by Issue Type
-- KPI: How long does each type typically take to resolve?
-- ============================================================
SELECT
    sr.issue_type,
    COUNT(*)                                        AS total_resolved,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, sr.created_at, sr.resolved_at)), 1) AS avg_hours_to_resolve,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, sr.created_at, sr.resolved_at)) / 24, 1) AS avg_days_to_resolve,
    MIN(TIMESTAMPDIFF(HOUR, sr.created_at, sr.resolved_at))             AS fastest_hours,
    MAX(TIMESTAMPDIFF(HOUR, sr.created_at, sr.resolved_at))             AS slowest_hours
FROM service_requests sr
WHERE sr.status IN ('RESOLVED', 'CLOSED')
  AND sr.resolved_at IS NOT NULL
GROUP BY sr.issue_type
ORDER BY avg_hours_to_resolve;


-- ============================================================
-- QUERY 4: Requests by Issue Type (Volume Report)
-- Shows most common request types for resource planning
-- ============================================================
SELECT
    issue_type,
    COUNT(*)                                        AS total_requests,
    SUM(CASE WHEN status = 'OPEN'        THEN 1 ELSE 0 END) AS open_count,
    SUM(CASE WHEN status = 'IN_PROGRESS' THEN 1 ELSE 0 END) AS in_progress_count,
    SUM(CASE WHEN status = 'RESOLVED'    THEN 1 ELSE 0 END) AS resolved_count,
    ROUND(SUM(CASE WHEN status IN ('RESOLVED','CLOSED') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS resolution_rate_pct
FROM service_requests
GROUP BY issue_type
ORDER BY total_requests DESC;


-- ============================================================
-- QUERY 5: Requests by Ward
-- Helps identify which wards have the most reported issues
-- ============================================================
SELECT
    ward,
    COUNT(*)                                        AS total_requests,
    SUM(CASE WHEN priority IN ('CRITICAL','HIGH') THEN 1 ELSE 0 END) AS high_priority_count,
    SUM(CASE WHEN status IN ('RESOLVED','CLOSED') THEN 1 ELSE 0 END) AS resolved_count,
    ROUND(SUM(CASE WHEN status IN ('RESOLVED','CLOSED') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS resolution_rate_pct
FROM service_requests
WHERE ward IS NOT NULL
GROUP BY ward
ORDER BY total_requests DESC;


-- ============================================================
-- QUERY 6: Overdue Requests (past target resolution date)
-- Escalation report — requests that missed their deadline
-- ============================================================
SELECT
    sr.request_id,
    sr.title,
    sr.issue_type,
    sr.priority,
    sr.status,
    sr.ward,
    d.department_name,
    sr.target_resolution,
    DATEDIFF(CURDATE(), sr.target_resolution)       AS days_overdue,
    c.full_name                                     AS requester
FROM service_requests sr
LEFT JOIN departments d ON sr.department_id = d.department_id
LEFT JOIN citizens c   ON sr.citizen_id = c.citizen_id
WHERE sr.target_resolution < CURDATE()
  AND sr.status NOT IN ('RESOLVED', 'CLOSED', 'CANCELLED')
ORDER BY days_overdue DESC;


-- ============================================================
-- QUERY 7: Crew Workload Summary
-- Shows how many open requests each crew is assigned to
-- ============================================================
SELECT
    cr.crew_name,
    cr.specialty,
    cr.is_available,
    COUNT(sr.request_id)                            AS assigned_requests,
    SUM(CASE WHEN sr.priority = 'CRITICAL' THEN 1 ELSE 0 END) AS critical_assigned,
    SUM(CASE WHEN sr.priority = 'HIGH'     THEN 1 ELSE 0 END) AS high_assigned
FROM crews cr
LEFT JOIN service_requests sr
       ON sr.assigned_crew_id = cr.crew_id
      AND sr.status IN ('IN_PROGRESS', 'ON_HOLD')
GROUP BY cr.crew_id, cr.crew_name, cr.specialty, cr.is_available
ORDER BY assigned_requests DESC;


-- ============================================================
-- QUERY 8: Monthly Request Volume Trend
-- Shows request volume and resolution rate per month
-- ============================================================
SELECT
    DATE_FORMAT(created_at, '%Y-%m')                AS month,
    COUNT(*)                                        AS total_submitted,
    SUM(CASE WHEN status IN ('RESOLVED','CLOSED') THEN 1 ELSE 0 END) AS resolved_that_month,
    ROUND(SUM(CASE WHEN status IN ('RESOLVED','CLOSED') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS resolution_rate_pct
FROM service_requests
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY month DESC;


-- ============================================================
-- QUERY 9: Request Intake Channel Analysis
-- Where are residents reporting issues from?
-- ============================================================
SELECT
    source_channel,
    COUNT(*)                                        AS total_requests,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM service_requests), 1) AS percentage
FROM service_requests
GROUP BY source_channel
ORDER BY total_requests DESC;


-- ============================================================
-- QUERY 10: Full Request Details — Joined View
-- Complete record for a given request ID (staff view)
-- Replace request_id = 2 with any ID
-- ============================================================
SELECT
    sr.request_id,
    sr.title,
    sr.description,
    sr.issue_type,
    sr.priority,
    sr.status,
    sr.address,
    sr.ward,
    sr.created_at,
    sr.target_resolution,
    sr.resolved_at,
    DATEDIFF(IFNULL(sr.resolved_at, NOW()), sr.created_at) AS days_to_resolve,
    sr.resolution_notes,
    sr.source_channel,
    c.full_name                                     AS requester_name,
    c.email                                         AS requester_email,
    c.phone                                         AS requester_phone,
    d.department_name,
    cr.crew_name,
    cr.specialty                                    AS crew_specialty,
    a.asset_name,
    a.asset_type,
    a.condition_rating                              AS asset_condition
FROM service_requests sr
LEFT JOIN citizens    c  ON sr.citizen_id       = c.citizen_id
LEFT JOIN departments d  ON sr.department_id    = d.department_id
LEFT JOIN crews       cr ON sr.assigned_crew_id = cr.crew_id
LEFT JOIN assets      a  ON sr.asset_id         = a.asset_id
WHERE sr.request_id = 2;


-- ============================================================
-- QUERY 11: Status History Audit Trail for a Request
-- Full change log for request ID = 2
-- ============================================================
SELECT
    sh.history_id,
    sh.changed_at,
    sh.old_status,
    sh.new_status,
    sh.changed_by,
    sh.change_note,
    TIMESTAMPDIFF(MINUTE,
        LAG(sh.changed_at) OVER (PARTITION BY sh.request_id ORDER BY sh.changed_at),
        sh.changed_at
    )                                               AS minutes_in_previous_status
FROM status_history sh
WHERE sh.request_id = 2
ORDER BY sh.changed_at;


-- ============================================================
-- QUERY 12: Asset Condition vs. Open Requests
-- Identifies infrastructure assets with most open complaints
-- ============================================================
SELECT
    a.asset_id,
    a.asset_name,
    a.asset_type,
    a.condition_rating,
    a.ward,
    d.department_name,
    COUNT(sr.request_id)                            AS total_requests,
    SUM(CASE WHEN sr.status NOT IN ('RESOLVED','CLOSED','CANCELLED') THEN 1 ELSE 0 END) AS open_requests
FROM assets a
LEFT JOIN service_requests sr ON sr.asset_id = a.asset_id
LEFT JOIN departments d       ON a.department_id = d.department_id
GROUP BY a.asset_id, a.asset_name, a.asset_type, a.condition_rating, a.ward, d.department_name
ORDER BY open_requests DESC, total_requests DESC;
