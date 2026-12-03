# 🛒 E-Commerce Customer Churn & Retention Analysis
## SQL to Power BI End-to-End Project

## 📌 Project Overview

This project focuses on analyzing e-commerce customer and order data using MySQL and Microsoft Power BI.

MySQL was used to store, query, and analyze the data. The SQL database was then connected to Power BI to create interactive dashboards that provide insights into customer churn, retention, customer behavior, and sales performance.

## 🎯 Project Objectives

- Analyze customer churn and retention.
- Identify active and churned customers.
- Understand customer purchasing behavior.
- Analyze customer distribution by city, state, and device.
- Evaluate acquisition channel performance.
- Monitor sales and order trends.
- Build interactive Power BI dashboards using SQL data.

## 🛠️ Tools & Technologies

- **MySQL:** Database management and SQL analysis
- **MySQL Workbench:** Writing and executing SQL queries
- **Microsoft Power BI:** Dashboard development
- **Power Query:** Data transformation
- **DAX:** KPI calculations and measures
- **GitHub:** Project documentation

## 📂 Database Structure

The project uses a Star Schema data model.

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

## 🔄 Project Workflow: SQL to Power BI

1. Prepared and cleaned customer and order datasets.
2. Imported the cleaned data into MySQL.
3. Created dimension and fact tables.
4. Established relationships using primary and foreign keys.
5. Performed customer, churn, retention, and sales analysis using SQL.
6. Connected the MySQL database to Power BI.
7. Imported the required tables into Power BI.
8. Created relationships and measures using DAX.
9. Developed three interactive dashboard pages.
10. Analyzed business performance through visualizations.

## 📊 Power BI Dashboard Pages

### Page 1 – Customer Overview

**KPIs:**
- Total Customers
- Churned Customers
- Active Customers

**Visualizations:**
- Active vs Churned Customers
- Customers by City
- Customers by State
- Customers by Acquisition Channel
- Customers by Preferred Category
- Customers by Device Type
- Customers by Customer Risk Category

### Page 2 – Churn & Retention Analysis

**KPIs:**
- Churned Customers
- Active Customers
- Churn Rate
- Retention Rate

**Visualizations:**
- Churned Customers by City
- Churned Customers by State
- Churned Customers by Device Type
- Churned Customers by Acquisition Channel
- Retention Rate by Acquisition Channel
- Retention Rate by Device Type
- Customer Risk Category

### Page 3 – Revenue & Orders

**KPIs:**
- Total Sales
- Total Orders
- Average Order Value

**Visualizations:**
- Date-wise Sales Trend
- Sales by City
- Sales by State
- Sales by Device Type
- Sales by Acquisition Channel
- Sales by Product Category
- Orders by Month

## 📈 Key Project Results

| Metric | Result |
|---|---:|
| Total Customers | 2,500 |
| Active Customers | 953 |
| Churned Customers | 1,547 |
| Retention Rate | 38.12% |
| Churn Rate | 61.88% |
| Total Orders | 38,214 |

## 🎛️ Dashboard Features

- Interactive slicers and filters
- Customer-level analysis
- City and state analysis
- Churn and retention KPIs
- Sales and order trend analysis
- Dynamic dashboard visualizations

## 💡 Business Recommendations

- Identify and engage inactive customers.
- Develop targeted customer retention campaigns.
- Monitor customer complaints and product returns.
- Evaluate acquisition channels based on retention.
- Track customer churn regularly.
- Use purchasing trends to improve business decisions.

## 📁 Project Structure

```text
E-Commerce-Customer-Churn-SQL-to-PowerBI/
│
├── Dataset/
│   └── Cleaned_Customers_and_Orders.xlsx
│
├── SQL/
│   └── Churn_Analysis.sql
│
├── PowerBI/
│   └── Churn_Dashboard.pbix
│
├── Images/
│   ├── Customer_Overview.png
│   ├── Churn_Retention.png
│   └── Revenue_Orders.png
│
└── README.md
```

## 🏁 Conclusion

This end-to-end project demonstrates how MySQL and Power BI can work together to transform e-commerce data into meaningful business insights.

It showcases practical skills in SQL querying, database management, data modeling, DAX calculations, KPI development, and interactive dashboard creation.

---

**Project Name:** E-Commerce Customer Churn & Retention Analysis  
**Workflow:** MySQL → Power BI  
**Domain:** E-Commerce  
**Author:** Ramya Krishna
