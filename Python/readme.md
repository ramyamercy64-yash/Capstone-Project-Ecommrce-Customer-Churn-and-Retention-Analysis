# 🐍 E-Commerce Customer Churn & Retention Analysis – Python

## 📌 Project Overview

This project focuses on analyzing e-commerce customer and order data using Python to understand customer churn, retention, purchasing behavior, and sales performance.

Python was used for data loading, data cleaning validation, exploratory data analysis (EDA), customer segmentation, and visualization.

The objective is to identify important business patterns and generate insights that can help improve customer retention.

## 🎯 Project Objectives

- Analyze customer churn and retention rates.
- Identify active and churned customers.
- Understand customer purchasing behavior.
- Analyze customer distribution by city and category.
- Evaluate customer spending patterns.
- Identify inactive and at-risk customer segments.
- Analyze monthly sales and order trends.
- Generate business insights through Python visualizations.

## 🛠️ Tools & Technologies

- Python
- Google Colab
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Excel

## 📂 Dataset Overview

The project uses two datasets:

### 1. Customers Dataset

Contains:
- Customer ID
- Signup Date
- Last Purchase Date
- Days Since Last Purchase
- Total Orders
- Total Items Purchased
- Total Spend
- Average Order Value
- Preferred Category
- Preferred Payment Method
- City and State
- Device Type
- Acquisition Channel
- Return Count
- Complaint Count
- Average Review Rating
- Discount Usage Percentage
- Churn Status

### 2. Orders Dataset

Contains:
- Order ID
- Customer ID
- Order Date
- Product Category
- Quantity
- Order Amount
- Payment Method
- Order Status

## 🔍 Python Analysis Performed

### 1. Data Loading and Inspection
- Imported datasets using Pandas.
- Inspected dataset shape and columns.
- Checked data types.
- Reviewed missing values and duplicates.

### 2. Data Quality Analysis
- Checked missing values.
- Identified unknown values.
- Validated date columns.
- Checked duplicate records.
- Reviewed numeric columns.

### 3. Customer Churn Analysis
- Total customer calculation.
- Active customer analysis.
- Churned customer analysis.
- Churn percentage calculation.
- Retention percentage calculation.

### 4. Customer Segmentation

Customers were classified using days since last purchase:

- Recently Purchased
- Inactive
- At Risk
- Highly Inactive

### 5. Customer Behavior Analysis
- Customers by city.
- Customers by preferred category.
- Customers by payment method.
- Customers by acquisition channel.
- Customers by device type.
- Customer churn by category.

### 6. Sales & Order Analysis
- Monthly order analysis.
- Monthly sales analysis.
- Order status analysis.
- Product category analysis.
- Customer spending analysis.

### 7. Customer Spending Analysis
- Average customer spending.
- Average number of orders.
- Customer count by churn status.

## 📊 Key Project Results

| Metric | Result |
|---|---:|
| Total Customers | 2,500 |
| Active Customers | 953 |
| Churned Customers | 1,547 |
| Retention Rate | 38.12% |
| Churn Rate | 61.88% |
| Total Orders | 38,214 |

## 📈 Python Visualizations

The analysis includes:
- Customer Churn Distribution
- Monthly Sales Trend
- Customers by City
- Customers by Product Category
- Customer Inactivity Segments
- Churn by Product Category
- Customer Spending Analysis

## 💡 Key Business Insights

- The customer churn rate is 61.88%.
- The active customer rate is 38.12%.
- Customer inactivity analysis helps identify customers who may need attention.
- City and product category analysis helps understand customer distribution.
- Spending analysis provides insights into customer purchasing behavior.

## 💼 Business Recommendations

1. Develop targeted campaigns for inactive customers.
2. Improve customer engagement through personalized offers.
3. Monitor customer complaints and product returns.
4. Analyze customer purchasing behavior.
5. Focus on improving customer retention.
6. Monitor churn and retention metrics regularly.

## 📁 Project Structure

```text
E-Commerce-Customer-Churn-Python/
│
├── Dataset/
│   └── Cleaned_Customers_and_Orders.xlsx
│
├── Python/
│   ├── EDA.ipynb
│   └── Ecommerce_Churn_Final_Report.xlsx
│
├── Images/
│   └── Python_Dashboard.png
│
└── README.md
```

## 🏁 Conclusion

This project demonstrates the use of Python for exploratory data analysis, customer churn analysis, customer segmentation, retention calculations, and business visualization.

It transforms e-commerce data into meaningful insights that can support better customer engagement and business decisions.

---

**Project:** E-Commerce Customer Churn & Retention Analysis  
**Tool:** Python  
**Platform:** Google Colab  
**Domain:** E-Commerce  
**Author:** Ramya Krishna
