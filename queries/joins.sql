-- 1. INNER JOIN

SELECT
    c.customer_id,
    c.company_name,
    o.order_id,
    o.order_date
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- 2. LEFT JOIN

SELECT
    c.customer_id,
    c.company_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- 3. RIGHT JOIN

SELECT
    c.customer_id,
    c.company_name,
    o.order_id,
    o.order_date
FROM customers c
RIGHT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- 4. FULL OUTER JOIN

SELECT
    c.customer_id,
    c.company_name,
    o.order_id,
    o.order_date
FROM customers c
FULL OUTER JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- 5. Find products that have never been ordered

SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_details od
    ON p.product_id = od.product_id
WHERE od.product_id IS NULL;

-- 6.Customers who never ordered using LEFT JOIN

SELECT
    c.customer_id,
    c.company_name,
    c.country
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 7. Join all three tables: Customers, Orders and Products

SELECT
    c.customer_id,
    c.company_name,
    o.order_id,
    p.product_id,
    p.product_name,
    od.quantity,
    od.unit_price
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
ORDER BY c.customer_id, o.order_id;