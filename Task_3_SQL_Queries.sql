-- ============================================================
-- ELEVATE LABS DATA ANALYST INTERNSHIP
-- Task 3: SQL for Data Analysis
-- Database: E-Commerce Store (PostgreSQL)
-- Tables: categories, customers, order_items, orders,
--         payments, products, reviews
--
-- Note:
-- These queries are based on the schema inspected in the
-- SQLParity online SQL playground. Run them in PostgreSQL.
-- ============================================================


-- ============================================================
-- SECTION 1: SELECT - RETRIEVE DATA
-- ============================================================

-- 1.1 Display all columns and records from the customers table.
SELECT *
FROM customers;

-- 1.2 Display the first 10 customer records.
SELECT *
FROM customers
LIMIT 10;

-- 1.3 Display customer first name, last name, and city.
SELECT
    first_name,
    last_name,
    city
FROM customers;

-- 1.4 Display product names and prices.
SELECT
    name,
    price
FROM products;

-- 1.5 Display the first 10 orders with selected details.
SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders
LIMIT 10;


-- ============================================================
-- SECTION 2: WHERE - FILTER RECORDS
-- ============================================================

-- 2.1 Find customers whose city is Mumbai.
SELECT *
FROM customers
WHERE city = 'Mumbai';

-- 2.2 Find products with a price greater than 1000.
SELECT
    name,
    price
FROM products
WHERE price > 1000;

-- 2.3 Find orders whose status is 'completed'.
-- If this returns no rows, inspect the distinct status values
-- in the orders table and adjust the condition accordingly.
SELECT
    order_id,
    customer_id,
    status
FROM orders
WHERE status = 'completed';

-- 2.4 Find products priced between 500 and 2000 (inclusive).
SELECT
    name,
    price
FROM products
WHERE price BETWEEN 500 AND 2000;


-- ============================================================
-- SECTION 3: ORDER BY - SORT RECORDS
-- ============================================================

-- 3.1 Sort products from lowest price to highest price.
SELECT
    name,
    price
FROM products
ORDER BY price ASC;

-- 3.2 Sort products from highest price to lowest price.
SELECT
    name,
    price
FROM products
ORDER BY price DESC;

-- 3.3 Display the 10 most expensive products.
SELECT
    name,
    price
FROM products
ORDER BY price DESC
LIMIT 10;

-- 3.4 Sort customers alphabetically by first name.
SELECT
    first_name,
    last_name,
    city
FROM customers
ORDER BY first_name ASC;


-- ============================================================
-- SECTION 4: GROUP BY - GROUP AND SUMMARISE DATA
-- ============================================================

-- 4.1 Count the number of customers in each city.
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- 4.2 Count the number of orders in each status.
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- 4.3 Calculate the average product price for each category.
SELECT
    c.name AS category,
    AVG(p.price) AS average_price
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id
GROUP BY c.name
ORDER BY average_price DESC;

-- 4.4 Calculate the total quantity sold for each product.
SELECT
    product_id,
    SUM(quantity) AS total_quantity_sold
FROM order_items
GROUP BY product_id
ORDER BY total_quantity_sold DESC;


-- ============================================================
-- END OF CURRENTLY PRACTISED QUERIES
-- More sections will be added as the remaining Task 3 topics
-- are completed: aggregate functions, joins, subqueries,
-- views, indexes, and additional analysis.
-- ============================================================
