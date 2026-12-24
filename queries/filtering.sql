-- ==========================================
-- NORTHWIND DATABASE: 20 SQL QUERIES
-- ==========================================

-- 1. Display all orders
SELECT *
FROM orders;


-- 2. Find orders placed after January 1, 1997
SELECT *
FROM orders
WHERE order_date > '1997-01-01';


-- 3. Find orders placed between two dates
SELECT *
FROM orders
WHERE order_date BETWEEN '1997-01-01' AND '1997-12-31';


-- 4. Find orders shipped to Germany
SELECT *
FROM orders
WHERE ship_country = 'Germany';


-- 5. Find orders shipped to Germany or France
SELECT *
FROM orders
WHERE ship_country IN ('Germany', 'France');


-- 6. Find orders placed after January 1, 1997
-- and shipped to Germany
SELECT *
FROM orders
WHERE order_date > '1997-01-01'
AND ship_country = 'Germany';


-- 7. Find the top 10 most expensive products
SELECT product_id, product_name, unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 10;


-- 8. Find products with a price greater than 50
SELECT product_name, unit_price
FROM products
WHERE unit_price > 50
ORDER BY unit_price DESC;


-- 9. Find customers whose company names start with 'A'
SELECT customer_id, company_name, country
FROM customers
WHERE company_name LIKE 'A%';


-- 10. Find customers whose company names end with 's'
SELECT customer_id, company_name
FROM customers
WHERE company_name LIKE '%s';


-- 11. Find customers from countries starting with 'U'
SELECT company_name, country
FROM customers
WHERE country LIKE 'U%';


-- 12. Replace NULL customer regions with 'Not Available'
SELECT
    customer_id,
    company_name,
    COALESCE(region, 'Not Available') AS region
FROM customers;


-- 13. Replace NULL freight values with 0
SELECT
    order_id,
    COALESCE(freight, 0) AS freight
FROM orders;


-- 14. Use CASE to classify orders based on shipping status
SELECT
    order_id,
    order_date,
    shipped_date,
    CASE
        WHEN shipped_date IS NULL THEN 'Not Shipped'
        ELSE 'Shipped'
    END AS shipping_status
FROM orders;


-- 15. Classify products based on their prices
SELECT
    product_name,
    unit_price,
    CASE
        WHEN unit_price >= 50 THEN 'Expensive'
        WHEN unit_price >= 20 THEN 'Moderate'
        ELSE 'Affordable'
    END AS price_category
FROM products;


-- 16. Count the number of orders placed by each country
SELECT
    ship_country,
    COUNT(*) AS total_orders
FROM orders
GROUP BY ship_country
ORDER BY total_orders DESC;


-- 17. Find the total number of customers in each country
SELECT
    country,
    COUNT(*) AS total_customers
FROM customers
GROUP BY country
ORDER BY total_customers DESC;


-- 18. Display product names along with their category names
SELECT
    p.product_name,
    c.category_name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;


-- 19. Find customers who have not placed any orders
SELECT
    c.customer_id,
    c.company_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- 20. Calculate the total sales amount for each order
SELECT
    order_id,
    SUM(unit_price * quantity * (1 - discount)) AS total_sales
FROM order_details
GROUP BY order_id
ORDER BY total_sales DESC;