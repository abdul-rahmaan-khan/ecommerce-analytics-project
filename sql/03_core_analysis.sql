-- =================
-- BUSINESS ANALYSIS
-- =================

-- ----------------
-- Revenue Analysis
-- ----------------

-- Total revenue
SELECT 
    ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM ecommerce_transactions
WHERE quantity > 0;

-- Monthly revenue trend
SELECT 
    DATE_FORMAT(invoice_date, '%Y-%m') AS month,
    ROUND(SUM(quantity * unit_price), 2) AS monthly_revenue
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY month
ORDER BY month;


-- -------------------
-- Product Performance
-- -------------------

-- Top products by units sold
SELECT 
    stock_code,
    description,
    SUM(quantity) AS total_units_sold
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY stock_code, description
ORDER BY total_units_sold DESC
LIMIT 10;

-- Top products by revenue
SELECT 
    stock_code,
    description,
    ROUND(SUM(quantity * unit_price), 2) AS product_revenue
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY stock_code, description
ORDER BY product_revenue DESC
LIMIT 10;

-- Average order value per product
SELECT
    stock_code,
    description,
    ROUND(
        SUM(quantity * unit_price) / COUNT(DISTINCT invoice_no),
        2
    ) AS avg_order_value
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY stock_code, description
ORDER BY avg_order_value DESC
LIMIT 10;


-- -------------------------
-- Geographic Analysis
-- -------------------------

-- Revenue by country
SELECT 
    country,
    ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY country
ORDER BY total_revenue DESC;

-- No. of orders by each country
SELECT 
    country,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM ecommerce_transactions
WHERE quantity > 0
GROUP BY country
ORDER BY total_orders DESC;


-- -----------------
-- Customer Analysis
-- -----------------

-- Top customers by total revenue
SELECT 
    customer_id,
    ROUND(SUM(quantity * unit_price), 2) AS customer_revenue
FROM ecommerce_transactions
WHERE quantity > 0
  AND customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY customer_revenue DESC
LIMIT 10;

-- Purchase frequency per customer
SELECT 
    customer_id,
    COUNT(DISTINCT invoice_no) AS number_of_orders
FROM ecommerce_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY number_of_orders DESC
LIMIT 10;