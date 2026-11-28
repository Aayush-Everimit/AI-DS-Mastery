/* ============================================================================
   ASSIGNMENT 2: SQL FILTERING, QUERY OPERATIONS & AGGREGATIONS
   Database: sql_remaster
   Concepts Covered:
     - DISTINCT & ORDER BY (ASC / DESC)
     - LIMIT and OFFSET (Pagination / Top-N slicing)
     - BETWEEN (Inclusive range filtering for dates and numbers)
     - IN and NOT IN (List membership filtering)
     - LIKE and Wildcards (%, _)
     - Logical Operators (AND, OR, NOT)
     - NULL Handling (IS NULL, IS NOT NULL, IFNULL, COALESCE)
     - Column Aliases & Conditional Logic (CASE WHEN)
     - Aggregate Functions (MIN, MAX, AVG, COUNT, SUM) & Conditional Aggregation
   ============================================================================ */

CREATE DATABASE IF NOT EXISTS sql_remaster;
USE sql_remaster;


-- ============================================================================
-- 1. SCHEMA & DUMMY DATA SETUP
-- ============================================================================
DROP TABLE IF EXISTS sales_orders;

CREATE TABLE sales_orders (
                              order_id INT PRIMARY KEY,
                              customer_name VARCHAR(50),
                              city VARCHAR(50),
                              category VARCHAR(30),
                              product_name VARCHAR(50),
                              quantity INT,
                              unit_price FLOAT,
                              discount FLOAT,
                              order_date DATE,
                              status VARCHAR(20)
);

INSERT INTO sales_orders VALUES
                             (1001, 'Aarav Sharma',   'Bengaluru', 'Electronics', 'Laptop Pro 15',       1, 85000.00, 5000.00, '2025-01-10', 'Delivered'),
                             (1002, 'Priya Verma',    'Mumbai',    'Furniture',   'Ergonomic Chair',     2, 12000.00, NULL,    '2025-01-12', 'Delivered'),
                             (1003, 'Rohan Gupta',    'Delhi',     'Electronics', 'Wireless Mouse',      5,  1500.00,  200.00, '2025-01-15', 'Cancelled'),
                             (1004, 'Ananya Singh',   'Bengaluru', 'Clothing',    'Winter Jacket',       3,  4000.00,  500.00, '2025-01-18', 'Delivered'),
                             (1005, 'Kabir Das',      'Hyderabad', 'Electronics', '4K Monitor',          2, 28000.00, NULL,    '2025-02-02', 'Shipped'),
                             (1006, 'Priya Verma',    'Mumbai',    'Electronics', 'Mechanical Keyboard', 1,  6500.00,  300.00, '2025-02-05', 'Delivered'),
                             (1007, 'Meera Nair',     'Chennai',   'Books',       'SQL Mastery Guide',   4,   800.00,    0.00, '2025-02-10', 'Delivered'),
                             (1008, 'Vikram Rathore', 'Delhi',     'Furniture',   'Standing Desk',       1, 22000.00, 1500.00, '2025-02-14', 'Pending'),
                             (1009, 'Sneha Reddy',    NULL,        'Clothing',    'Running Shoes',       2,  3500.00, NULL,    '2025-02-20', 'Delivered'),
                             (1010, 'Aarav Sharma',   'Bengaluru', 'Books',       'Data Engineering 101',3,  1200.00,  100.00, '2025-03-01', 'Returned'),
                             (1011, 'Karan Malhotra', 'Pune',      'Electronics', 'USB-C Hub',           6,  2000.00, NULL,    '2025-03-05', 'Delivered'),
                             (1012, 'Neha Joshi',     'Mumbai',    'Clothing',    'Cotton T-Shirt',      5,   900.00,   50.00, '2025-03-10', 'Shipped');


-- ============================================================================
-- LEVEL 1: EASY (FILTERING, SORTING & PATTERN MATCHING)
-- ============================================================================

-- Q1: [Concepts: DISTINCT, IS NOT NULL, ORDER BY ASC]
-- Get a unique list of all cities from sales_orders, sorted alphabetically (A -> Z),
-- excluding any NULL cities.
SELECT DISTINCT city
FROM sales_orders
WHERE city IS NOT NULL
ORDER BY city ASC;


-- Q2: [Concepts: ORDER BY DESC, LIMIT, OFFSET]
-- Find the 2nd and 3rd most expensive orders based on unit_price.
-- Note: OFFSET 1 skips the 1st row; LIMIT 2 fetches the next 2 rows.
SELECT *
FROM sales_orders
ORDER BY unit_price DESC
    LIMIT 2 OFFSET 1;


-- Q3: [Concepts: BETWEEN, AND]
-- Retrieve all orders placed between '2025-02-01' and '2025-02-28' (inclusive)
-- where quantity is between 2 and 5.
SELECT *
FROM sales_orders
WHERE order_date BETWEEN '2025-02-01' AND '2025-02-28'
  AND quantity BETWEEN 2 AND 5;


-- Q4: [Concepts: IN, NOT IN, AND]
-- List all orders from 'Bengaluru', 'Mumbai', or 'Delhi' whose status is NOT
-- 'Cancelled' or 'Returned'.
-- Note: Never include NULL inside a NOT IN list, as it causes unexpected empty results.
SELECT *
FROM sales_orders
WHERE city IN ('Bengaluru', 'Mumbai', 'Delhi')
  AND status NOT IN ('Cancelled', 'Returned');


-- Q5: [Concepts: LIKE, Wildcards (% and _), OR]
-- Find all customers whose customer_name either starts with 'A' OR has 'a' as the
-- second letter of their name (e.g., Karan).
-- Note: '%' matches zero or more characters; '_' matches exactly ONE character.
SELECT *
FROM sales_orders
WHERE customer_name LIKE 'A%'
   OR customer_name LIKE '_a%';


-- ============================================================================
-- LEVEL 2: MEDIUM (LOGICAL OPERATORS, NULL FUNCTIONS & CASE WHEN)
-- ============================================================================

-- Q6: [Concepts: AND, OR, NOT / <>]
-- Find orders that are either in 'Electronics' with unit_price > 10000,
-- OR in 'Furniture' where status is NOT 'Cancelled'.
-- Note: Use '=' or '<>' / '!=' for strings (IS / IS NOT is reserved for NULL/BOOLEAN).
SELECT *
FROM sales_orders
WHERE (category = 'Electronics' AND unit_price > 10000)
   OR (category = 'Furniture' AND NOT status = 'Cancelled');


-- Q7: [Concepts: COALESCE, IFNULL, Column Aliases]
-- Display order_id, customer_name, clean city ('City Unknown' if NULL), and net_total
-- calculated as (quantity * unit_price) - discount (treating NULL discounts as 0).
-- Note: Any arithmetic operation involving NULL evaluates to NULL unless wrapped.
SELECT
    order_id,
    customer_name,
    COALESCE(city, 'City Unknown') AS clean_city,
    ((COALESCE(quantity, 0) * COALESCE(unit_price, 0)) - IFNULL(discount, 0)) AS net_total
FROM sales_orders;


-- Q8: [Concepts: CASE WHEN ... THEN ... ELSE ... END, Aliases]
-- Categorize orders into 'Budget' (< 3000), 'Mid-Range' (3000-20000), or 'Premium' (> 20000).
-- Note: CASE evaluates top-to-bottom and stops at the first TRUE condition.
SELECT
    order_id,
    product_name,
    unit_price,
    CASE
        WHEN unit_price < 3000 THEN 'Budget'
        WHEN unit_price BETWEEN 3000 AND 20000 THEN 'Mid-Range'
        ELSE 'Premium'
        END AS price_tier
FROM sales_orders;


-- ============================================================================
-- LEVEL 3: HARD (AGGREGATE FUNCTIONS & CONDITIONAL AGGREGATION)
-- ============================================================================

-- Q9: [Concepts: COUNT, SUM, AVG, MIN, MAX, WHERE]
-- Find total orders, total quantity sold, average price, lowest price, and highest price
-- across all 'Delivered' orders in a single summary row.
SELECT
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(AVG(unit_price), 2) AS avg_unit_price,
    MIN(unit_price) AS lowest_price,
    MAX(unit_price) AS highest_price
FROM sales_orders
WHERE status = 'Delivered';


-- Q10: [Concepts: GROUP BY, COUNT, SUM, ORDER BY DESC]
-- Show total orders and gross revenue per category, sorted from highest revenue to lowest.
SELECT
    category,
    COUNT(category) AS category_count,
    SUM(quantity * unit_price) AS revenue
FROM sales_orders
GROUP BY category
ORDER BY revenue DESC;


-- Q11A: [Concepts: GROUP BY + COUNT (Vertical Breakdown)]
-- Count orders grouped vertically by each individual status.
SELECT
    status,
    COUNT(status) AS status_count
FROM sales_orders
GROUP BY status;


-- Q11B: [Concepts: Conditional Aggregation (SUM + CASE WHEN Horizontal Pivot)]
-- Count 'Delivered', 'Pending'/'Shipped', and 'Cancelled'/'Returned' orders in 1 row.
SELECT
    SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN status IN ('Pending', 'Shipped') THEN 1 ELSE 0 END) AS in_progress_orders,
    SUM(CASE WHEN status IN ('Cancelled', 'Returned') THEN 1 ELSE 0 END) AS failed_orders
FROM sales_orders;


-- Q12: [Concepts: Full Query Execution Pipeline (WHERE -> GROUP BY -> SUM/COALESCE -> ORDER BY -> LIMIT)]
-- Find the top 2 cities by total net revenue in 2025, excluding NULL cities and 'Cancelled' orders.
-- Note: Dates must always be enclosed in single quotes ('YYYY-MM-DD').
SELECT
    city,
    SUM((quantity * unit_price) - COALESCE(discount, 0)) AS total_net_revenue
FROM sales_orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31'
  AND city IS NOT NULL
  AND status NOT IN ('Cancelled')
GROUP BY city
ORDER BY total_net_revenue DESC
    LIMIT 2;
