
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

# Display first 5 rows
print(df.head())

# Check dataset information
print(df.info())

# Check number of rows and columns
print("Dataset Shape:", df.shape)
print(df)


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

# Display first 5 rows
print(df.head())

# Check dataset information
print(df.info())

# Check number of rows and columns
print("Dataset Shape:", df.shape)
print(df)

df.isnull().sum()


#duplicate records
df.duplicated().sum()

df.describe()

print("Total Customers:", df['customer_id'].nunique())

date_columns = [
    'signup_date',
    'last_purchase_date',
    'analysis_date'
]

for col in date_columns:
    df[col] = pd.to_datetime(df[col], errors='coerce')

print(df[date_columns].dtypes)

#statistical summary
print("\nStatistical Summary:")
print(df.describe())

#check the churn distribution
print("\nCustomer Churn Distribution:")
print(df['churn_status'].value_counts())

print("\nChurn Percentage:")
print(df['churn_status'].value_counts(normalize=True) * 100)