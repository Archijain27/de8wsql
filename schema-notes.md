# Northwind Database – Schema Notes

## Database Information
- Database Name: northwind
- Database Type: PostgreSQL
- Source: https://github.com/pthom/northwind_psql

## Tables and Primary Keys

| Table Name | Primary Key |
|---|---|
| customers | customer_id |
| orders | order_id |
| products | product_id |
| employees | employee_id |
| categories | category_id |

## SQL Queries Executed

### 1. Customers
```sql
SELECT * FROM customers;
```
Primary Key: `customer_id`

### 2. Orders
```sql
SELECT * FROM orders;
```
Primary Key: `order_id`

### 3. Products
```sql
SELECT * FROM products;
```
Primary Key: `product_id`

### 4. Employees
```sql
SELECT * FROM employees;
```
Primary Key: `employee_id`

### 5. Categories
```sql
SELECT * FROM categories;
```
Primary Key: `category_id`

## Learning Outcome
- Loaded the Northwind sample database into PostgreSQL.
- Practiced SELECT * queries.
- Explored five database tables.
- Identified primary keys and understood their purpose.