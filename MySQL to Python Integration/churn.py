#import libraries
import pandas as pd
from sqlalchemy import create_engine, text

engine = create_engine(
    "mysql+pymysql://root:root@localhost:3306/ecommerce_churn"
)

try:
    with engine.connect() as conn:
    
        print("MySQL Connected Successfully!")
      

except Exception as e:
    print("Connection Error:", e)


# Read data from MySQL database
query = "SELECT * FROM `1cust`"

df = pd.read_sql(query, engine)

print("Data read successfully from the database!")


# Customer Churn Analysis

total_customers = df['customer_id'].nunique()

churned_customers = (df['churn_status'] == 'Churned').sum()

active_customers = (df['churn_status'] == 'Active').sum()

churn_rate = (churned_customers / total_customers) * 100

active_rate = (active_customers / total_customers) * 100

print("CUSTOMER CHURN ANALYSIS")
print("-----------------------")

print("Total Customers:", total_customers)
print("Churned Customers:", churned_customers)
print("Active Customers:", active_customers)

print("Churn Rate:", round(churn_rate, 2), "%")
print("Active Customer Rate:", round(active_rate, 2), "%")


#Customer Churn by Spending

churn_spending = df.groupby('churn_status').agg(
    Total_Customers=('customer_id', 'nunique'),
    Total_Spending=('total_spend_inr', 'sum'),
    Average_Spending=('total_spend_inr', 'mean'),
    Average_Orders=('total_orders', 'mean'),
    Average_Order_Value=('average_order_value_inr', 'mean')
).round(2)

print(churn_spending)

#Customer Churn by Category
category_churn = df.groupby(
    ['preferred_category', 'churn_status']
).size().unstack(fill_value=0)

print(category_churn)

#Customer Churn by payment method
payment_churn = df.groupby(
    ['preferred_payment_method', 'churn_status']
).size().unstack(fill_value=0)

print(payment_churn)



#customer segmentation based on churn status and spending

# CUSTOMER SEGMENTATION

def customer_segment(days):
    if days >= 90:
        return 'Highly Inactive'
    elif days >= 60:
        return 'At Risk'
    elif days >= 30:
        return 'Inactive'
    else:
        return 'Recently Purchased'

df['customer_segment'] = df['days_since_last_purchase'].apply(customer_segment)

# Segment Summary

segment_analysis = df.groupby('customer_segment').agg(
    Total_Customers=('customer_id', 'nunique'),
    Total_Spending=('total_spend_inr', 'sum'),
    Average_Spending=('total_spend_inr', 'mean'),
    Average_Orders=('total_orders', 'mean')
).round(2)

print("\nCUSTOMER SEGMENTATION ANALYSIS")
print(segment_analysis)

# Segment Percentage

segment_percentage = (
    df['customer_segment'].value_counts(normalize=True) * 100
).round(2)

print("\nCUSTOMER SEGMENT PERCENTAGE")
print(segment_percentage)
#customer life time value
clv_analysis = df.groupby('churn_status').agg(
    Total_Customers=('customer_id', 'nunique'),
    Total_Revenue=('total_spend_inr', 'sum'),
    Average_CLV=('total_spend_inr', 'mean'),
    Average_Orders=('total_orders', 'mean')
).round(2)

print("\nCUSTOMER LIFETIME VALUE ANALYSIS")
print(clv_analysis)

#pie chart
import matplotlib.pyplot as plt

churn_counts = df['churn_status'].value_counts()

plt.figure(figsize=(7, 7))

plt.pie(
    churn_counts,
    labels=churn_counts.index,
    autopct='%1.1f%%',
    startangle=90
)

plt.title('Customer Churn Distribution')
plt.show()

import matplotlib.pyplot as plt

segment_counts = df['customer_segment'].value_counts()

plt.figure(figsize=(9, 5))

plt.bar(
    segment_counts.index,
    segment_counts.values
)

plt.title('Customer Segmentation Analysis')
plt.xlabel('Customer Segment')
plt.ylabel('Number of Customers')
plt.xticks(rotation=20)
plt.tight_layout()

plt.show()
import matplotlib.pyplot as plt

clv_data = df.groupby('churn_status')['total_spend_inr'].mean()

plt.figure(figsize=(8, 5))

plt.bar(
    clv_data.index,
    clv_data.values
)

plt.title('Average Customer Lifetime Value')
plt.xlabel('Customer Status')
plt.ylabel('Average Spending (₹)')

plt.tight_layout()
plt.show()


import matplotlib.pyplot as plt

clv_data = df.groupby('churn_status')['total_spend_inr'].mean()

plt.figure(figsize=(8, 5))

plt.bar(
    clv_data.index,
    clv_data.values
)

plt.title('Average Customer Lifetime Value')
plt.xlabel('Customer Status')
plt.ylabel('Average Spending (₹)')

plt.tight_layout()
plt.show()

import matplotlib.pyplot as plt
import pandas as pd

payment_data = pd.crosstab(
    df['preferred_payment_method'],
    df['churn_status']
)

payment_data.plot(
    kind='bar',
    figsize=(10, 6)
)

plt.title('Customer Churn by Payment Method')
plt.xlabel('Payment Method')
plt.ylabel('Number of Customers')
plt.xticks(rotation=30)
plt.legend(title='Customer Status')
plt.tight_layout()
plt.show()

import matplotlib.pyplot as plt
import pandas as pd

category_data = pd.crosstab(
    df['preferred_category'],
    df['churn_status']
)

category_data.plot(
    kind='bar',
    figsize=(10, 6)
)

plt.title('Customer Churn by Product Category')
plt.xlabel('Product Category')
plt.ylabel('Number of Customers')
plt.xticks(rotation=30)
plt.legend(title='Customer Status')
plt.tight_layout()
plt.show()


import matplotlib.pyplot as plt
import pandas as pd

fig, axes = plt.subplots(2, 2, figsize=(15, 10))

# 1. Churn Distribution
churn_counts = df['churn_status'].value_counts()

axes[0, 0].pie(
    churn_counts,
    labels=churn_counts.index,
    autopct='%1.1f%%',
    startangle=90
)
axes[0, 0].set_title('Customer Churn Distribution')

# 2. Customer Segmentation
segment_counts = df['customer_segment'].value_counts()

axes[0, 1].bar(
    segment_counts.index,
    segment_counts.values
)
axes[0, 1].set_title('Customer Segmentation')
axes[0, 1].tick_params(axis='x', rotation=20)

# 3. CLV Comparison
clv_data = df.groupby('churn_status')['total_spend_inr'].mean()

axes[1, 0].bar(
    clv_data.index,
    clv_data.values
)
axes[1, 0].set_title('Average Customer Spending')
axes[1, 0].set_ylabel('Spending (₹)')

# 4. Payment Method Analysis
payment_data = pd.crosstab(
    df['preferred_payment_method'],
    df['churn_status']
)

payment_data.plot(
    kind='bar',
    ax=axes[1, 1]
)
axes[1, 1].set_title('Churn by Payment Method')
axes[1, 1].tick_params(axis='x', rotation=25)

fig.suptitle(
    'E-Commerce Customer Churn & Retention Dashboard',
    fontsize=16
)

plt.tight_layout()

plt.savefig(
    'customer_churn_dashboard.png',
    dpi=300,
    bbox_inches='tight'
)

plt.show()