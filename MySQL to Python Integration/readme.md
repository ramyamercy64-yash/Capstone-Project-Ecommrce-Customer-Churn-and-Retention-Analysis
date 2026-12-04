# Python – E-Commerce Customer Churn & Retention Analysis

## Project Overview
This project analyzes e-commerce customer data using Python to understand customer churn, purchasing behavior, customer segmentation, and customer lifetime value.

Customer data is retrieved from a MySQL database and analyzed using Python libraries.

## Tools & Technologies
- Python
- Pandas
- NumPy
- Matplotlib
- MySQL
- SQLAlchemy
- VS Code

## Database Connection
Connected Python with MySQL using SQLAlchemy and PyMySQL.

Retrieved customer records from the `1cust` table in the `ecommerce_churn` database.

## Analysis Performed

### 1. Customer Churn Analysis
- Total customers
- Active customers
- Churned customers
- Churn percentage

### 2. Customer Spending Analysis
- Total customer spending
- Average spending
- Average order count
- Active vs. churned customer comparison

### 3. Customer Segmentation
Customers were classified using days since their last purchase:

| Segment | Condition |
|---|---|
| Recently Purchased | Below 30 days |
| Inactive | 30–59 days |
| At Risk | 60–89 days |
| Highly Inactive | 90 days or more |

### 4. Customer Lifetime Value (CLV)
Compared historical average customer spending and average orders between Active and Churned customers.

### 5. Payment Method Analysis
Compared Active and Churned customers by preferred payment method.

### 6. Category-wise Churn Analysis
Analyzed customer churn across product categories.

## Key Results

| Metric | Result |
|---|---:|
| Total Customers | 2,500 |
| Active Customers | 953 |
| Churned Customers | 1,547 |
| Churn Rate | 61.88% |
| Active Rate | 38.12% |
| Average CLV – Active | ₹59,874.98 |
| Average CLV – Churned | ₹57,390.45 |

## Python Visualizations

The project includes:
- Customer Churn Distribution
- Customer Segmentation
- CLV Comparison
- Payment Method Analysis
- Category-wise Churn Analysis
- Customer Churn Dashboard

## Project Structure

```text
Python/
├── ecommrce.py
├── Images/
│   ├── churn_distribution.png
│   ├── customer_segmentation.png
│   ├── clv_comparison.png
│   ├── payment_analysis.png
│   ├── category_wise_churn.png
│   └── customer_churn_dashboard.png
└── README.md
```

## Business Insights
- The customer churn rate is 61.88%.
- Highly Inactive customers represent 62.20% of the customer base.
- Active customers have higher average historical spending than churned customers.
- Customer segmentation can help prioritize retention campaigns.

## Conclusion
Python analysis provides insights into customer churn, spending behavior, and retention opportunities. These findings can support data-driven business decisions and customer retention strategies.
