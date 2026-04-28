-- Gym Management System - Useful Report Queries

-- 1. Total Revenue Report (Grouped by Plan)
SELECT 
    mp.plan_name,
    COUNT(s.subscription_id) AS total_subscriptions,
    SUM(s.amount_paid) AS total_revenue
FROM 
    membership_plans mp
LEFT JOIN 
    subscriptions s ON mp.plan_id = s.plan_id
WHERE 
    s.payment_status = 'Paid'
GROUP BY 
    mp.plan_name
ORDER BY 
    total_revenue DESC;

-- 2. Expiring Memberships in the Next 30 Days
SELECT 
    m.first_name,
    m.last_name,
    m.email,
    m.phone,
    mp.plan_name,
    s.end_date
FROM 
    members m
JOIN 
    subscriptions s ON m.member_id = s.member_id
JOIN 
    membership_plans mp ON s.plan_id = mp.plan_id
WHERE 
    s.end_date BETWEEN CURRENT_DATE AND (CURRENT_DATE + INTERVAL '30 days')
ORDER BY 
    s.end_date ASC;

-- 3. Member Attendance Statistics (Last 30 Days)
SELECT 
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(a.attendance_id) AS total_visits,
    ROUND(AVG(EXTRACT(EPOCH FROM (a.check_out - a.check_in)) / 60)) AS avg_duration_minutes
FROM 
    members m
JOIN 
    attendance a ON m.member_id = a.member_id
WHERE 
    a.check_in >= (CURRENT_DATE - INTERVAL '30 days')
    AND a.check_out IS NOT NULL
GROUP BY 
    m.member_id, m.first_name, m.last_name
ORDER BY 
    total_visits DESC;

-- 4. Active Members vs Inactive Members Count
SELECT 
    membership_status,
    COUNT(*) AS total_count
FROM 
    members
GROUP BY 
    membership_status;

-- 5. Equipment Maintenance Report
SELECT 
    equipment_name,
    category,
    status,
    maintenance_date
FROM 
    equipment
WHERE 
    status IN ('Under Maintenance', 'Out of Order')
    OR maintenance_date <= CURRENT_DATE
ORDER BY 
    maintenance_date ASC;

-- 6. Trainer Workload (Number of assigned schedules)
SELECT 
    t.first_name,
    t.last_name,
    t.specialization,
    COUNT(ws.schedule_id) AS total_sessions
FROM 
    trainers t
LEFT JOIN 
    workout_schedules ws ON t.trainer_id = ws.trainer_id
GROUP BY 
    t.trainer_id, t.first_name, t.last_name, t.specialization
ORDER BY 
    total_sessions DESC;
