-- =============
-- DATA OVERVIEW
-- =============


-- Sample records
SELECT *
FROM ecommerce_transactions
LIMIT 10;

-- Total No. of records
SELECT COUNT(*) AS total_rows
FROM ecommerce_transactions;

-- Transaction date range
SELECT 
    MIN(invoice_date) AS first_transaction,
    MAX(invoice_date) AS last_transaction
FROM ecommerce_transactions;

-- Customers with no ID
SELECT 
    COUNT(*) AS guest_orders
FROM ecommerce_transactions
WHERE customer_id IS NULL;

-- No. of return transactions
SELECT 
    COUNT(*) AS return_rows
FROM ecommerce_transactions
WHERE quantity < 0;