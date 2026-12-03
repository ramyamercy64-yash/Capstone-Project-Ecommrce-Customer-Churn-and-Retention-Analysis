# 🛒 E-Commerce Customer Churn & Retention Analysis
## MySQL to Python Integration Using VS Code

## 📌 Project Overview

This project demonstrates how to connect a MySQL database with Python using Visual Studio Code (VS Code).

Customer and order data stored in MySQL are imported into Python using SQLAlchemy and Pandas for further data analysis and business insights.

The main objective is to retrieve structured data from MySQL, perform analysis using Python, and understand customer churn, retention, and purchasing behavior.

## 🎯 Project Objectives

- Connect MySQL database with Python.
- Import SQL tables into Python.
- Retrieve data using SQL queries.
- Execute SQL queries directly from Python.
- Filter and analyze customer records.
- Perform customer churn and retention analysis.
- Integrate database operations with Python.

## 🛠️ Tools & Technologies

- Python
- Visual Studio Code (VS Code)
- MySQL
- MySQL Workbench
- Pandas
- SQLAlchemy
- MySQL Connector
- Jupyter Notebook (if used)

## 🔄 Project Workflow

1. Created and stored customer and order tables in MySQL.
2. Installed the required Python libraries.
3. Configured the MySQL database connection in VS Code.
4. Connected Python to MySQL using SQLAlchemy.
5. Imported SQL tables into Pandas DataFrames.
6. Executed SQL queries from Python.
7. Retrieved filtered customer and order information.
8. Performed data analysis using Pandas.

## 📦 Python Libraries

```python
pip install pandas sqlalchemy pymysql
```

## 🔌 MySQL Database Connection

```python
import pandas as pd
from sqlalchemy import create_engine, text

engine = create_engine(
    "mysql+pymysql://username:password@localhost:3306/database_name"
)

print("Database connected successfully")
```

## 📥 Import SQL Tables into Python

### Import Customer Table

```python
query = "SELECT * FROM `1cust`"

customers = pd.read_sql(query, engine)

print(customers.head())
```

### Import Orders Table

```python
query = "SELECT * FROM `1orders`"

orders = pd.read_sql(query, engine)

print(orders.head())
```

## 🔍 Execute SQL Queries Using Python

### Retrieve Customers by City

```python
query = text("""
SELECT *
FROM `1cust`
WHERE city = :city
""")

df = pd.read_sql(
    query,
    engine,
    params={"city": "New York"}
)

print(df.head())
```

### Retrieve Churned Customers

```python
query = """
SELECT *
FROM `1cust`
WHERE churn_status = 'Churned'
"""

churned_customers = pd.read_sql(query, engine)

print(churned_customers.head())
```

## 📊 Python Analysis

After importing the SQL tables into Python, the following analysis can be performed:

- Total customer analysis
- Active and churned customer analysis
- Customer retention rate
- Customer churn rate
- Customer distribution by city
- Customer purchasing behavior
- Sales and order analysis
- Customer spending analysis

## 📈 Key Project Results

| Metric | Result |
|---|---:|
| Total Customers | 2,500 |
| Active Customers | 953 |
| Churned Customers | 1,547 |
| Retention Rate | 38.12% |
| Churn Rate | 61.88% |
| Total Orders | 38,214 |

## 📁 Project Structure

```text
E-Commerce-Customer-Churn-MySQL-to-Python/
│
├── SQL/
│   └── Churn_Analysis.sql
│
├── Python/
│   └── MySQL_to_Python_Analysis.py
│
├── Dataset/
│   └── Cleaned_Customers_and_Orders.xlsx
│
├── Reports/
│   └── Ecommerce_Churn_Final_Report.xlsx
│
└── README.md
```

## 🏁 Conclusion

This project demonstrates how to integrate MySQL with Python using VS Code.

It showcases practical skills in database connectivity, SQL query execution, data extraction, Pandas DataFrame creation, and customer churn analysis.

---

**Project:** E-Commerce Customer Churn & Retention Analysis  
**Workflow:** MySQL → Python  
**IDE:** Visual Studio Code  
**Database:** MySQL  
**Libraries:** Pandas, SQLAlchemy, PyMySQL  
**Domain:** E-Commerce  
**Author:** Ramya Krishna
