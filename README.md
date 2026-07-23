![Python](https://img.shields.io/badge/Python-3.13-blue)

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-blue)

![Power BI](https://img.shields.io/badge/PowerBI-Dashboard-yellow)

![Machine Learning](https://img.shields.io/badge/Scikit--Learn-KMeans-orange)

# 🛍️ Online Retail Analytics

An end-to-end Data Analytics project using **Python, PostgreSQL, SQL, Power BI, and Machine Learning** to analyze retail transactions and segment customers based on purchasing behavior.

---

## 📌 Project Overview

This project analyzes the **Online Retail II** dataset and demonstrates the complete data analytics workflow from raw data to business insights.

The project includes:

- Data Cleaning
- Exploratory Data Analysis (EDA)
- SQL Business Analysis
- Power BI Dashboard
- Customer Segmentation using Machine Learning

---

## 📈 Project Results

| Metric | Value |
|---------|-------:|
| 💰 Total Revenue | 10,620,00468 |
| 🛒 Total Orders | 20,612 |
| 👥 Total Customers | 4,339 |
| 📦 Total Products | 3,943 |
| 🌍 Countries | 38 |
| 📅 Analysis Period | Dec 2010 - Dec 2011 |

---
## 🎯 Objectives

- Clean raw retail transaction data
- Analyze customer purchasing behavior
- Identify sales trends
- Build an interactive dashboard
- Segment customers using Machine Learning
- Generate business recommendations

---

## 🛠️ Tech Stack

| Category | Tools |
|----------|-------|
| Programming | Python |
| Data Analysis | Pandas |
| Visualization | Matplotlib |
| Database | PostgreSQL |
| Query Language | SQL |
| Dashboard | Power BI |
| Machine Learning | Scikit-learn |

---

## 📂 Project Structure

```text
Online-Retail-Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_eda.ipynb
│   └── 04_customer_segmentation.ipynb
│
├── sql/
│   ├── 01_basic_queries.sql
│   ├── 02_intermediate_queries.sql
│   ├── 03_window_functions.sql
│   └── 04_views.sql
│
├── dashboard/
│   └── OnlineRetailDashboard.pbix
│
├── images/
│
├── requirements.txt
├── README.md
└── LICENSE
```

---

## 🔄 Project Workflow

```text
Raw Dataset
      │
      ▼
Data Cleaning
      │
      ▼
Exploratory Data Analysis
      │
      ▼
SQL Analysis
      │
      ▼
Power BI Dashboard
      │
      ▼
Machine Learning
      │
      ▼
Business Insight
```

---

## 📊 Exploratory Data Analysis

### Monthly Revenue Trend

![Monthly Revenue](images/monthly_revenue.png)

### Top 10 Countries

![Top Countries](images/top_10_countries.png)

### Top Products

![Top Products](images/top_products.png)

### Revenue Distribution

![Revenue Distribution](images/revenue_distribution.png)

---

## 📈 SQL Analysis

SQL analysis includes:

- Basic Queries
- Aggregate Functions
- Business Analysis
- Window Functions
- SQL Views

---

## 📊 Dashboard

![Dashboard](images/dashboard.png)

Dashboard includes:

- Total Revenue
- Total Orders
- Total Customers
- Total Products
- Monthly Revenue Trend
- Top Countries
- Top Customers
- Top Products
- Revenue by Hour
- Revenue by Weekday

---

## 🤖 Machine Learning

Customer segmentation was performed using:

- RFM Analysis
- StandardScaler
- Elbow Method
- K-Means Clustering
- Silhouette Score

### Elbow Method

![Elbow](images/elbow_method.png)

### Customer Segmentation

![Cluster](images/customer_segmentation.png)

---

## 🤖 Machine Learning Results

| Model | K-Means Clustering |
|--------|--------------------|
| Features | Recency, Frequency, Monetary |
| Number of Clusters | 4 |
| Evaluation | Silhouette Score | 0.61 |

---

## 💡 Business Insights

Key findings include:

- United Kingdom contributes the highest revenue.
- A small number of customers generate a significant portion of total sales.
- Sales increase during the holiday season.
- Several products consistently dominate sales volume.
- Customer segmentation helps identify high-value and at-risk customers.

---

## 💡 Business Impact

This project helps businesses to:

- Identify high-value customers.
- Detect customers at risk of churning.
- Understand purchasing behavior across different countries.
- Monitor monthly sales performance.
- Support marketing decisions using customer segmentation.

---

## 🚀 Future Improvements

- Sales Forecasting
- Customer Churn Prediction
- Interactive Web Dashboard
- Automated ETL Pipeline
- Cloud Deployment

---

## 📚 Dataset

Online Retail II Dataset

Source:
UCI Machine Learning Repository

---

## 👨‍💻 Author

**Akdani Awal Apriansyah**

GitHub:
https://github.com/danniiapr09