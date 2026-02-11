-- =====================================
-- SCHEMA: E-commerce Transactions Table
-- =====================================


CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE ecommerce_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    
    invoice_no     VARCHAR(20) NOT NULL,
    stock_code     VARCHAR(20) NOT NULL,
    description    VARCHAR(255),
    quantity       INT,
    invoice_date   DATETIME NOT NULL,
    unit_price     DECIMAL(10,2) NOT NULL,
    customer_id    INT,
    country        VARCHAR(100) NOT NULL
);