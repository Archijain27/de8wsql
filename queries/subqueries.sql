-- 1. Customers and their orders

SELECT
    c.customer_id,
    c.company_name,
    o.order_id
FROM customers c
JOIN (
    SELECT customer_id, order_id
    FROM orders
) o
    ON c.customer_id = o.customer_id;

-- 2. Products and their categories

SELECT
    p.product_id,
    p.product_name,
    (
        SELECT c.category_name
        FROM categories c
        WHERE c.category_id = p.category_id
    ) AS category_name
FROM products p;

-- 3. Orders and customer names

SELECT
    o.order_id,
    (
        SELECT c.company_name
        FROM customers c
        WHERE c.customer_id = o.customer_id
    ) AS company_name,
    o.order_date
FROM orders o;

-- Products priced above their category average

SELECT
    p.product_id,
    p.product_name,
    p.category_id,
    p.unit_price
FROM products p
WHERE p.unit_price > (
    SELECT AVG(p2.unit_price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY p.category_id, p.unit_price DESC;

-- Customers active in 2023 but not in 2024

SELECT
    c.customer_id,
    c.company_name
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_date >= DATE '1996-01-01'
  AND o.order_date < DATE '1997-01-01'

EXCEPT

SELECT
    c.customer_id,
    c.company_name
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_date >= DATE '1997-01-01'
  AND o.order_date < DATE '1998-01-01'

ORDER BY customer_id;
