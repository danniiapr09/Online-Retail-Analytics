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
-- 1. ROW_NUMBER()
-- Business Question:
-- Bagaimana memberikan nomor urut pada transaksi
-- berdasarkan revenue tertinggi?
-- ==========================================================

SELECT
    invoice,
    revenue,
    ROW_NUMBER() OVER(
        ORDER BY revenue DESC
    ) AS row_number
FROM retail_sales;

-- ==========================================================
-- 2. RANK()
-- Business Question:
-- Bagaimana memberi peringkat transaksi
-- berdasarkan revenue?
-- ==========================================================

SELECT
    invoice,
    revenue,
    RANK() OVER(
        ORDER BY revenue DESC
    ) AS ranking
FROM retail_sales;

-- ==========================================================
-- 3. DENSE_RANK()
-- Business Question:
-- Bagaimana memberi peringkat
-- tanpa ada nomor yang terlewati ketika nilainya sama?
==========================================================

SELECT
    invoice,
    revenue,
    DENSE_RANK() OVER(
        ORDER BY revenue DESC
    ) AS dense_rank
FROM retail_sales;

-- ==========================================================
-- 4. Ranking Customer
-- Business Question:
-- Siapa customer dengan total spending terbesar?
==========================================================

SELECT
    "Customer ID",
    SUM(revenue) AS total_spending,
    RANK() OVER(
        ORDER BY SUM(revenue) DESC
    ) AS customer_rank
FROM retail_sales
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID";

-- ==========================================================
-- 5. Revenue per Country Ranking
-- Business Question:
-- Negara mana yang memiliki total revenue tertinggi?
==========================================================

SELECT
    country,
    SUM(revenue) AS total_revenue,
    RANK() OVER(
        ORDER BY SUM(revenue) DESC
    ) AS country_rank
FROM retail_sales
GROUP BY country;

-- ==========================================================
-- 6. Running Total Revenue
-- Business Question:
-- Bagaimana perkembangan akumulasi revenue dari waktu ke waktu?
==========================================================

SELECT
    InvoiceDate,
    revenue,
    SUM(revenue) OVER(
        ORDER BY InvoiceDate
    ) AS running_total
FROM retail_sales;

-- ==========================================================
-- 7. LAG()
-- Business Question:
-- Berapa selisih revenue dibanding transaksi sebelumnya?
==========================================================

SELECT
    InvoiceDate,
    revenue,
    LAG(revenue) OVER(
        ORDER BY InvoiceDate
    ) AS previous_revenue
FROM retail_sales;

-- ==========================================================
-- 8. LEAD()
-- Business Question:
-- Berapa revenue transaksi berikutnya?
==========================================================

SELECT
    InvoiceDate,
    revenue,
    LEAD(revenue) OVER(
        ORDER BY InvoiceDate
    ) AS next_revenue
FROM retail_sales;

-- ==========================================================
-- 9. Ranking Product per Country
-- Business Question:
-- Produk apa yang paling banyak terjual di setiap negara?
==========================================================

SELECT
    country,
    description,
    SUM(quantity) AS total_quantity,
    RANK() OVER(
        PARTITION BY country
        ORDER BY SUM(quantity) DESC
    ) AS product_rank
FROM retail_sales
GROUP BY country, description;

-- ==========================================================
-- 10. Average Revenue per Country
-- Business Question:
-- Berapa rata-rata revenue transaksi di setiap negara?
==========================================================

SELECT
    country,
    revenue,
    ROUND(
        AVG(revenue) OVER(
            PARTITION BY country
        )::NUMERIC,
        2
    ) AS avg_country_revenue
FROM retail_sales;