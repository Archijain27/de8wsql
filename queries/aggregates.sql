-- 1. Revenue, order count and AOV per country

SELECT
    c.country,
    SUM(od.unit_price * od.quantity * (1 - od.discount)) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(od.unit_price * od.quantity * (1 - od.discount))
        / COUNT(DISTINCT o.order_id) AS average_order_value
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY c.country
ORDER BY total_revenue DESC;

-- 2. Revenue, order count and AOV per month

SELECT
    DATE_TRUNC('month', o.order_date) AS order_month,
    SUM(od.unit_price * od.quantity * (1 - od.discount)) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(od.unit_price * od.quantity * (1 - od.discount))
        / COUNT(DISTINCT o.order_id) AS average_order_value
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;

-- 3. Customers with more than 5 orders using HAVING

SELECT
    c.customer_id,
    c.company_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.company_name
HAVING COUNT(o.order_id) > 5
ORDER BY total_orders DESC;
