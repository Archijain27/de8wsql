-- 1. SELF JOIN: Employee-Manager Hierarchy

SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    m.employee_id AS manager_id,
    m.first_name || ' ' || m.last_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.reports_to = m.employee_id
ORDER BY e.employee_id;

-- 2. CROSS JOIN: Date-by-Product Grid

SELECT
    d.order_date,
    p.product_id,
    p.product_name
FROM (
    SELECT generate_series(
        DATE '1997-01-01',
        DATE '1997-01-07',
        INTERVAL '1 day'
    )::date AS order_date
) d
CROSS JOIN products p
ORDER BY d.order_date, p.product_id;

-- 3. Orders Without Shipments: LEFT JOIN

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.shipped_date
FROM orders o
LEFT JOIN orders s
    ON o.order_id = s.order_id
WHERE s.shipped_date IS NULL;

-- 4. Orders Without Shipments: NOT EXISTS

SELECT
    o.order_id,
    o.customer_id,
    o.order_date
FROM orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM orders s
    WHERE s.order_id = o.order_id
      AND s.shipped_date IS NOT NULL
);