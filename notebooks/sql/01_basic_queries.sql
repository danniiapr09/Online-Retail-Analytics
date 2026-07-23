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

-- 1. Preview Data
SELECT *
FROM retail_sales
LIMIT 10;

-- 2. Total Rows
SELECT COUNT(*) AS total_rows
FROM retail_sales;

-- 3. Total Revenue
SELECT ROUND(SUM(revenue),2) AS total_revenue
FROM retail_sales;

-- 4. Average Price
SELECT ROUND(AVG(price),2) AS average_price
FROM retail_sales;

-- 5. Minimum Price
SELECT MIN(price) AS minimum_price
FROM retail_sales;

-- 6. Maximum Price
SELECT MAX(price) AS maximum_price
FROM retail_sales;

-- 7. Total Quantity
SELECT SUM(quantity) AS total_quantity
FROM retail_sales;

-- 8. Total Orders
SELECT COUNT(DISTINCT invoice) AS total_orders
FROM retail_sales;

-- 9. Total Customers
SELECT COUNT(DISTINCT "Customer ID") AS total_customers
FROM retail_sales;

-- 10. Total Products
SELECT COUNT(DISTINCT stockcode) AS total_products
FROM retail_sales;

-- 11. List Countries
SELECT DISTINCT country
FROM retail_sales
ORDER BY country;