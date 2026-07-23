/*
==========================================================
Project     : Online Retail Analytics
Author      : Akdani Awal Apriansyah
Role        : Data Analyst Portfolio Project
Database    : PostgreSQL
Dataset     : Online Retail II
Description : SQL queries for business analysis using
              the Online Retail II dataset.
==========================================================
*/

-- ==========================================================
-- 1. Top 10 Countries by Revenue
-- Business Question:
-- Negara mana yang menghasilkan revenue terbesar?
-- ==========================================================

SELECT
    country,
    ROUND(SUM(revenue)::NUMERIC, 2) AS total_revenue
FROM retail_sales
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;


-- ==========================================================
-- 2. Top 10 Customers by Spending
-- Business Question:
-- Siapa customer dengan total pembelian terbesar?
-- ==========================================================

SELECT
    "Customer ID",
    ROUND(SUM(revenue)::NUMERIC, 2) AS total_spending
FROM retail_sales
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
ORDER BY total_spending DESC
LIMIT 10;


-- ==========================================================
-- 3. Top 10 Best Selling Products
-- Business Question:
-- Produk apa yang paling banyak terjual?
-- ==========================================================

SELECT
    description,
    SUM(quantity) AS total_sold
FROM retail_sales
GROUP BY description
ORDER BY total_sold DESC
LIMIT 10;


-- ==========================================================
-- 4. Revenue by Country
-- Business Question:
-- Berapa total revenue setiap negara?
-- ==========================================================

SELECT
    country,
    ROUND(SUM(revenue)::NUMERIC, 2) AS total_revenue
FROM retail_sales
GROUP BY country
ORDER BY total_revenue DESC;


-- ==========================================================
-- 5. Average Revenue per Customer
-- Business Question:
-- Berapa rata-rata spending setiap customer?
-- ==========================================================

SELECT
    "Customer ID",
    ROUND(AVG(revenue)::NUMERIC, 2) AS average_spending
FROM retail_sales
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
ORDER BY average_spending DESC
LIMIT 10;

-- ==========================================================
-- 6. Revenue per Month
-- Business Question:
-- Bagaimana tren revenue setiap bulan?
-- ==========================================================

SELECT
    TO_CHAR(InvoiceDate, 'Mon YYYY') AS month,
    ROUND(SUM(revenue)::NUMERIC,2) AS total_revenue
FROM retail_sales
GROUP BY DATE_TRUNC('month', InvoiceDate),
         TO_CHAR(InvoiceDate, 'Mon YYYY')
ORDER BY DATE_TRUNC('month', InvoiceDate);

-- ==========================================================
-- 7. Revenue per Weekday
-- Business Question:
-- Hari apa yang menghasilkan revenue terbesar?
-- ==========================================================

SELECT
    weekday,
    ROUND(SUM(revenue)::NUMERIC, 2) AS total_revenue
FROM retail_sales
GROUP BY weekday
ORDER BY total_revenue DESC;

-- ==========================================================
-- 8. Revenue per Hour
-- Business Question:
-- Jam berapa transaksi paling tinggi?
-- ==========================================================

SELECT
    EXTRACT(HOUR FROM InvoiceDate) AS hour,
    ROUND(SUM(revenue)::NUMERIC,2) AS total_revenue
FROM retail_sales
GROUP BY hour
ORDER BY hour;

-- ==========================================================
-- 9. Top 10 Invoice by Revenue
-- Business Question:
-- Invoice mana yang memiliki nilai transaksi terbesar?
-- ==========================================================

SELECT
    invoice,
    ROUND(SUM(revenue)::NUMERIC, 2) AS total_revenue
FROM retail_sales
GROUP BY invoice
ORDER BY total_revenue DESC
LIMIT 10;

-- ==========================================================
-- 10. Average Order Value (AOV)
-- Business Question:
-- Berapa rata-rata nilai setiap invoice?
-- ==========================================================

SELECT
    ROUND(AVG(order_total)::NUMERIC, 2) AS average_order_value
FROM (
    SELECT
        invoice,
        SUM(revenue) AS order_total
    FROM retail_sales
    GROUP BY invoice
) AS orders;

-- ==========================================================
-- 11. Top 10 Countries by Quantity Sold
-- Business Question:
-- Negara mana yang membeli produk dalam jumlah terbanyak?
-- ==========================================================

SELECT
    country,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY country
ORDER BY total_quantity DESC
LIMIT 10;

-- ==========================================================
-- 12. Average Quantity per Invoice
-- Business Question:
-- Berapa rata-rata jumlah produk yang dibeli dalam setiap transaksi?
-- ==========================================================

SELECT
    invoice,
    ROUND(AVG(quantity),2) AS average_quantity
FROM retail_sales
GROUP BY invoice
ORDER BY average_quantity DESC
LIMIT 10;

-- ==========================================================
-- 13. Most Purchased Products
-- Business Question:
-- Produk apa yang paling sering dibeli oleh pelanggan?
-- ==========================================================

SELECT
    description,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY description
ORDER BY total_transactions DESC
LIMIT 10;

-- ==========================================================
-- 14. Customers with Most Orders
-- Business Question:
-- Siapa pelanggan dengan frekuensi transaksi tertinggi?
-- ==========================================================

SELECT
    "Customer ID",
    COUNT(DISTINCT invoice) AS total_orders
FROM retail_sales
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
ORDER BY total_orders DESC
LIMIT 10;

-- ==========================================================
-- 15. Average Product Price
-- Business Question:
-- Produk mana yang memiliki rata-rata harga tertinggi?
-- ==========================================================

SELECT
    description,
    ROUND(AVG(price)::NUMERIC,2) AS average_price
FROM retail_sales
GROUP BY description
ORDER BY average_price DESC
LIMIT 10;