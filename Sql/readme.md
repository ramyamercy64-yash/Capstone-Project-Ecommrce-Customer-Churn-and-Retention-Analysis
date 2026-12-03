# E-Commerce Customer Churn & Retention Analysis – SQL Project

## 📌 Project Overview

This project focuses on analyzing e-commerce customer and order data using MySQL.

The objective is to identify customer churn patterns, understand purchasing behavior, analyze sales performance, and generate meaningful business insights using SQL queries.

## 🎯 Project Objectives

- Analyze total, active, and churned customers.
- Calculate customer churn and retention rates.
- Identify customer purchasing patterns.
- Analyze sales and order performance.
- Find top-performing product categories.
- Analyze customer behavior by city, state, and device.
- Understand customer inactivity and risk segments.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- Relational Database
- Data Analysis

## 📂 Database Structure

The project uses customer and order data organized into dimension and fact tables.

### Dimension Tables

- Dim_Customer
- Dim_Product
- Dim_Payment
- Dim_Date
- Dim_City
- Dim_State
- Dim_Device
- Dim_Acquisition_Channel

### Fact Table

- Fact_Orders

## 🔍 SQL Analysis Performed

### 1. Customer Analysis
- Total number of customers
- Active customers
- Churned customers
- Customer distribution by city and state
- Customers by acquisition channel
- Customers by preferred category

### 2. Churn & Retention Analysis
- Customer churn rate
- Customer retention rate
- Customer inactivity analysis
- Customer risk segmentation
- Churn analysis by device type
- Churn analysis by acquisition channel

### 3. Sales & Order Analysis
- Total order amount
- Total number of orders
- Average order value
- Monthly sales trends
- Monthly order trends
- Sales by product category
- Sales by city and state
- Order status analysis

### 4. Customer Behavior Analysis
- Customer purchase frequency
- Customer spending patterns
- Average customer order value
- Return and complaint analysis
- Preferred payment method analysis

## 📊 Key Business Questions

1. How many customers are active and churned?
2. What is the overall customer churn rate?
3. Which cities have the highest customer count?
4. Which acquisition channels bring the most customers?
5. Which customer segments have higher inactivity?
6. What are the monthly sales and order trends?
7. Which product categories generate the highest sales?
8. Which payment methods are preferred by customers?

## 💡 Key Project Findings

| Metric | Result |
|---|---:|
| Total Customers | 2,500 |
| Active Customers | 953 |
| Churned Customers | 1,547 |
| Retention Rate | 38.12% |
| Churn Rate | 61.88% |
| Total Orders | 38,214 |

## 💼 Business Recommendations

- Focus on customers with high inactivity.
- Develop targeted customer retention campaigns.
- Monitor customer complaints and product returns.
- Analyze acquisition channels to understand customer quality.
- Monitor monthly sales and order performance.
- Improve customer engagement through personalized offers.

## 📁 Project Structure

```text
E-Commerce-Customer-Churn-SQL/
│
├── Dataset/
│   └── Cleaned_Customers_and_Orders.xlsx
│
├── SQL/
│   └── Churn_Analysis.sql
│
└── README.md
```

## 🏁 Conclusion

This SQL project demonstrates the use of MySQL for data querying, customer analysis, churn analysis, retention calculations, and sales performance analysis.

It helps transform structured e-commerce data into useful business insights for better customer retention and decision-making.

---

**Project:** E-Commerce Customer Churn & Retention Analysis  
**Tool:** MySQL  
**Domain:** E-Commerce  
**Author:** Ramya Krishna
