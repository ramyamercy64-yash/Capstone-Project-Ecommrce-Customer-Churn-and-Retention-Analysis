CREATE DATABASE ecommerce_churn;

USE ecommerce_churn;
show tables;

DESCRIBE `1cust`;

DESCRIBE `1orders`;
select * from 1cust; 
select * from 1orders; 

SELECT COUNT(*) FROM 1cust;

SELECT COUNT(*) FROM 1orders;

SELECT * FROM 1cust LIMIT 10;

SELECT * FROM 1orders LIMIT 10;

#Check duplicate Customer IDs
SELECT
    customer_id,
    COUNT(*) AS total_count
FROM `1cust`
GROUP BY customer_id
HAVING COUNT(*) > 1;


#Check NULL values
SELECT
    COUNT(*) AS total_records,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(signup_date IS NULL) AS null_signup_date,
    SUM(last_purchase_date IS NULL) AS null_last_purchase_date,
    SUM(analysis_date IS NULL) AS null_analysis_date,
    SUM(city IS NULL) AS null_city,
    SUM(state IS NULL) AS null_state,
    SUM(device_type IS NULL) AS null_device,
    SUM(acquisition_channel IS NULL) AS null_acquisition
FROM `1cust`;

#Check Unknown values

SELECT city, COUNT(*)
FROM `1cust`
GROUP BY city;

SELECT device_type, COUNT(*)
FROM `1cust`
GROUP BY device_type;

SELECT acquisition_channel, COUNT(*)
FROM `1cust`
GROUP BY acquisition_channel;

SELECT churn_status, COUNT(*)
FROM `1cust`
GROUP BY churn_status;


SELECT
    signup_date,
    last_purchase_date,
    analysis_date
FROM `1cust`
LIMIT 10;



SELECT
    'preferred_category' AS column_name,
    COUNT(*) AS unknown_count
FROM `1cust`
WHERE LOWER(TRIM(preferred_category)) = 'unknown'

UNION ALL

SELECT
    'preferred_payment_method',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(preferred_payment_method)) = 'unknown'

UNION ALL

SELECT
    'city',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(city)) = 'unknown'

UNION ALL

SELECT
    'state',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(state)) = 'unknown'

UNION ALL

SELECT
    'device_type',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(device_type)) = 'unknown'

UNION ALL

SELECT
    'acquisition_channel',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(acquisition_channel)) = 'unknown'

UNION ALL

SELECT
    'churn_status',
    COUNT(*)
FROM `1cust`
WHERE LOWER(TRIM(churn_status)) = 'unknown';


SELECT
    COUNT(*) AS total_records,

    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS customer_id_missing,

    SUM(signup_date IS NULL OR TRIM(signup_date) = '') AS signup_date_missing,

    SUM(last_purchase_date IS NULL OR TRIM(last_purchase_date) = '') AS last_purchase_date_missing,

    SUM(analysis_date IS NULL OR TRIM(analysis_date) = '') AS analysis_date_missing,

    SUM(preferred_category IS NULL OR TRIM(preferred_category) = '') AS category_missing,

    SUM(preferred_payment_method IS NULL OR TRIM(preferred_payment_method) = '') AS payment_missing,

    SUM(city IS NULL OR TRIM(city) = '') AS city_missing,

    SUM(state IS NULL OR TRIM(state) = '') AS state_missing,

    SUM(device_type IS NULL OR TRIM(device_type) = '') AS device_missing,

    SUM(acquisition_channel IS NULL OR TRIM(acquisition_channel) = '') AS acquisition_missing,

    SUM(churn_status IS NULL OR TRIM(churn_status) = '') AS churn_missing

FROM `1cust`;


SELECT
    DATE(signup_date) AS signup_date,
    DATE(last_purchase_date) AS last_purchase_date,
    DATE(analysis_date) AS analysis_date
FROM `1cust`;
select* from 1cust

DESCRIBE `1orders`;
select * from 1orders

SELECT order_date
FROM `1orders`
LIMIT 15;


SELECT
    COUNT(*) AS total_records,
    SUM(order_date IS NULL OR TRIM(order_date) = '') AS missing_dates
FROM `1orders`;


SELECT COUNT(*) AS unknown_dates
FROM `1orders`
WHERE LOWER(TRIM(order_date)) = 'unknown';

# check the unknown values
SELECT 'product_category' AS column_name, COUNT(*) AS unknown_count
FROM `1orders`
WHERE LOWER(TRIM(product_category)) = 'unknown'

UNION ALL

SELECT 'payment_method', COUNT(*)
FROM `1orders`
WHERE LOWER(TRIM(payment_method)) = 'unknown'

UNION ALL

SELECT 'order_status', COUNT(*)
FROM `1orders`
WHERE LOWER(TRIM(order_status)) = 'unknown';


SELECT
    SUM(product_category IS NULL OR TRIM(product_category) = '') AS missing_category,
    SUM(payment_method IS NULL OR TRIM(payment_method) = '') AS missing_payment,
    SUM(order_status IS NULL OR TRIM(order_status) = '') AS missing_status
FROM `1orders`;



SELECT
    COUNT(*) AS total_records,

    SUM(order_id IS NULL OR TRIM(order_id) = '') AS missing_order_id,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS missing_customer_id,
    SUM(order_date IS NULL OR TRIM(order_date) = '') AS missing_order_date,
    SUM(product_category IS NULL OR TRIM(product_category) = '') AS missing_product_category,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(order_amount_inr IS NULL) AS missing_order_amount,
    SUM(payment_method IS NULL OR TRIM(payment_method) = '') AS missing_payment_method,
    SUM(order_status IS NULL OR TRIM(order_status) = '') AS missing_order_status,
    SUM(quantity_was_imputed IS NULL OR TRIM(quantity_was_imputed) = '') AS missing_quantity_flag,
    SUM(order_amount_was_imputed IS NULL OR TRIM(order_amount_was_imputed) = '') AS missing_amount_flag,
    SUM(order_date_is_unknown IS NULL OR TRIM(order_date_is_unknown) = '') AS missing_date_flag

FROM `1orders`;


ALTER TABLE `1orders`
ADD COLUMN order_date_new DATE;
SET SQL_SAFE_UPDATES = 0;
UPDATE `1orders`
SET order_date_new =
STR_TO_DATE(LEFT(TRIM(order_date), 10), '%Y-%m-%d')
WHERE order_date IS NOT NULL
AND LOWER(TRIM(order_date)) <> 'unknown'
AND TRIM(order_date) <> '';
SELECT order_date, order_date_new
FROM `1orders`
LIMIT 15;
describe 1orders


ALTER TABLE `1orders`
DROP COLUMN order_date;

ALTER TABLE `1orders`
RENAME COLUMN order_date_new TO order_date;


DESCRIBE `1orders`;
select * from 1orders
# duplicate_count
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM `1orders`
GROUP BY order_id
HAVING COUNT(*) > 1;

#standardizing text values.

SELECT DISTINCT product_category
FROM `1orders`
ORDER BY product_category;

SELECT DISTINCT payment_method
FROM `1orders`
ORDER BY payment_method;

SELECT DISTINCT order_status
FROM 1orders
ORDER BY order_status;

#validate the quantity column.
SELECT
    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    SUM(quantity = 0) AS zero_quantity,
    SUM(quantity < 0) AS negative_quantity,
    SUM(quantity IS NULL) AS missing_quantity
FROM `1orders`;

#validate the order_amount_inr column.
SELECT
    MIN(order_amount_inr) AS minimum_amount,
    MAX(order_amount_inr) AS maximum_amount,
    AVG(order_amount_inr) AS average_amount,
    SUM(order_amount_inr = 0) AS zero_amount,
    SUM(order_amount_inr < 0) AS negative_amount,
    SUM(order_amount_inr IS NULL) AS missing_amount
FROM `1orders`;

#whether all orders have valid customer IDs

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS missing_customer_ids
FROM `1orders`;

#check whether every customer_id in the orders table exists in the customer table.

SELECT COUNT(*) AS unmatched_customer_ids
FROM `1orders` o
LEFT JOIN `1cust` c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

#Check imputation flags Let's check whether any quantity or order amount values were imputed.

SELECT
    quantity_was_imputed,
    COUNT(*) AS record_count
FROM `1orders`
GROUP BY quantity_was_imputed;

#Check order amount imputation
SELECT
    order_amount_was_imputed,
    COUNT(*) AS record_count
FROM `1orders`
GROUP BY order_amount_was_imputed;

#Check the order date unknown flag
SELECT
    order_date_is_unknown,
    
    COUNT(*) AS record_count
FROM `1orders`
GROUP BY order_date_is_unknown;


#customer table

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM `1cust`;


#check missing values

SELECT
    COUNT(*) AS total_records,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS missing_customer_id,
    SUM(signup_date IS NULL OR TRIM(signup_date) = '') AS missing_signup_date,
    SUM(last_purchase_date IS NULL OR TRIM(last_purchase_date) = '') AS missing_last_purchase_date,
    SUM(analysis_date IS NULL OR TRIM(analysis_date) = '') AS missing_analysis_date,
    SUM(days_since_last_purchase IS NULL) AS missing_days,
    SUM(total_orders IS NULL) AS missing_total_orders,
    SUM(total_items_purchased IS NULL) AS missing_items,
    SUM(total_spend_inr IS NULL) AS missing_spend,
    SUM(average_order_value_inr IS NULL) AS missing_avg_order_value,
    SUM(preferred_category IS NULL OR TRIM(preferred_category) = '') AS missing_category,
    SUM(preferred_payment_method IS NULL OR TRIM(preferred_payment_method) = '') AS missing_payment,
    SUM(city IS NULL OR TRIM(city) = '') AS missing_city,
    SUM(state IS NULL OR TRIM(state) = '') AS missing_state,
    SUM(device_type IS NULL OR TRIM(device_type) = '') AS missing_device,
    SUM(acquisition_channel IS NULL OR TRIM(acquisition_channel) = '') AS missing_channel,
    SUM(return_count IS NULL) AS missing_returns,
    SUM(complaint_count IS NULL) AS missing_complaints,
    SUM(average_review_rating IS NULL) AS missing_rating,
    SUM(discount_usage_pct IS NULL) AS missing_discount,
    SUM(churn_status IS NULL OR TRIM(churn_status) = '') AS missing_churn_status
FROM `1cust`;

SELECT
    MIN(signup_date) AS earliest_signup,
    MAX(signup_date) AS latest_signup,
    MIN(last_purchase_date) AS earliest_purchase,
    MAX(last_purchase_date) AS latest_purchase,
    MIN(analysis_date) AS earliest_analysis,
    MAX(analysis_date) AS latest_analysis
FROM `1cust`;


select* from 1cust

SELECT
    analysis_date,
    STR_TO_DATE(analysis_date, '%Y-%m-%d %H.%i.%s') AS converted_date
FROM `1cust`
LIMIT 10;
UPDATE `1cust`
SET analysis_date = DATE(
    STR_TO_DATE(analysis_date, '%Y-%m-%d %H.%i.%s')
);

ALTER TABLE `1cust`
MODIFY COLUMN analysis_date DATE;

SELECT analysis_date
FROM `1cust`
LIMIT 10;


SELECT
    signup_date,
    STR_TO_DATE(signup_date, '%Y-%m-%d %H.%i.%s') AS converted_signup_date,
    last_purchase_date,
    STR_TO_DATE(last_purchase_date, '%Y-%m-%d %H.%i.%s') AS converted_last_purchase_date
FROM `1cust`
LIMIT 10;

UPDATE `1cust`
SET signup_date = DATE(
    STR_TO_DATE(signup_date, '%Y-%m-%d %H.%i.%s')
);

UPDATE `1cust`
SET last_purchase_date = DATE(
    STR_TO_DATE(last_purchase_date, '%Y-%m-%d %H.%i.%s')
);

ALTER TABLE `1cust`
MODIFY COLUMN signup_date DATE,
MODIFY COLUMN last_purchase_date DATE;

SELECT signup_date, last_purchase_date
FROM `1cust`
LIMIT 10;
select* from 1cust


#dim tables

CREATE TABLE dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50) UNIQUE
);

INSERT INTO dim_customer (customer_id)
SELECT DISTINCT customer_id
FROM `1cust`
WHERE customer_id IS NOT NULL
  AND TRIM(customer_id) <> '';
    SELECT * FROM dim_customer;
  
  #dim_product
  
  CREATE TABLE dim_product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_category VARCHAR(100) UNIQUE
);

INSERT INTO dim_product (product_category)
SELECT DISTINCT product_category
FROM `1orders`
WHERE product_category IS NOT NULL
  AND TRIM(product_category) <> '';
  
  SELECT * FROM dim_product;
  
  #dim_date
  CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE,
    year INT,
    month_number INT,
    month_name VARCHAR(20),
    quarter VARCHAR(5),
    day_number INT,
    day_name VARCHAR(20)
);
SELECT
    MIN(order_date) AS start_date,
    MAX(order_date) AS end_date
FROM `1orders`;

SET SESSION cte_max_recursion_depth = 2000;

INSERT INTO dim_date (
    date_key,
    full_date,
    year,
    month_number,
    month_name,
    quarter,
    day_number,
    day_name
)
WITH RECURSIVE date_series AS (
    SELECT DATE('2024-01-06') AS dt

    UNION ALL

    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM date_series
    WHERE dt < '2026-11-04'
)
SELECT
    DATE_FORMAT(dt, '%Y%m%d') + 0,
    dt,
    YEAR(dt),
    MONTH(dt),
    MONTHNAME(dt),
    CONCAT('Q', QUARTER(dt)),
    DAY(dt),
    DAYNAME(dt)
FROM date_series;

SELECT *
FROM dim_date
ORDER BY full_date
LIMIT 10;

#dim_device

CREATE TABLE dim_device (
    device_key INT AUTO_INCREMENT PRIMARY KEY,
    device_type VARCHAR(50) UNIQUE
);

INSERT INTO dim_device (device_type)
SELECT DISTINCT device_type
FROM `1cust`
WHERE device_type IS NOT NULL
  AND TRIM(device_type) <> '';
  
  SELECT * FROM dim_device;
  
  #dim_acquisition
  CREATE TABLE dim_acquisition (
    acquisition_key INT AUTO_INCREMENT PRIMARY KEY,
    acquisition_channel VARCHAR(100) UNIQUE
);
INSERT INTO dim_acquisition (acquisition_channel)
SELECT DISTINCT acquisition_channel
FROM `1cust`
WHERE acquisition_channel IS NOT NULL
  AND TRIM(acquisition_channel) <> '';
  SELECT * FROM dim_acquisition;
  
  #dim_city
  
  CREATE TABLE dim_city (
    city_key INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100) UNIQUE
);
INSERT INTO dim_city (city)
SELECT DISTINCT city
FROM `1cust`
WHERE city IS NOT NULL
  AND TRIM(city) <> '';
  SELECT * FROM dim_city;
  
  #dim_state
  CREATE TABLE dim_state (
    state_key INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100) UNIQUE
);
  INSERT INTO dim_state (state)
SELECT DISTINCT state
FROM `1cust`
WHERE state IS NOT NULL
  AND TRIM(state) <> '';
  
  SELECT * FROM dim_state;
  
  #dim_payment
  CREATE TABLE dim_payment (
    payment_key INT AUTO_INCREMENT PRIMARY KEY,
    payment_method VARCHAR(100) UNIQUE
);
INSERT INTO dim_payment (payment_method)
SELECT DISTINCT payment_method
FROM `1orders`
WHERE payment_method IS NOT NULL
  AND TRIM(payment_method) <> '';
  SELECT * FROM dim_payment;
  
  # dim_order_status
  CREATE TABLE dim_order_status (
    status_key INT AUTO_INCREMENT PRIMARY KEY,
    order_status VARCHAR(50) UNIQUE
);
INSERT INTO dim_order_status (order_status)
SELECT DISTINCT order_status
FROM `1orders`
WHERE order_status IS NOT NULL
  AND TRIM(order_status) <> '';
  SELECT * FROM dim_order_status;
  
  #fact_orders
  CREATE TABLE fact_orders (
    order_key INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50),
    customer_key INT,
    product_key INT,
    date_key INT,
    payment_key INT,
    status_key INT,
    quantity INT,
    order_amount DECIMAL(12,2),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (payment_key)
        REFERENCES dim_payment(payment_key),

    FOREIGN KEY (status_key)
        REFERENCES dim_order_status(status_key)
);
DESCRIBE fact_orders;

INSERT INTO fact_orders (
    order_id,
    customer_key,
    product_key,
    date_key,
    payment_key,
    status_key,
    quantity,
    order_amount
)
SELECT
    o.order_id,
    dc.customer_key,
    dp.product_key,
    dd.date_key,
    dpay.payment_key,
    dos.status_key,
    o.quantity,
    o.order_amount_inr
FROM `1orders` o
LEFT JOIN dim_customer dc
    ON o.customer_id = dc.customer_id
LEFT JOIN dim_product dp
    ON o.product_category = dp.product_category
LEFT JOIN dim_date dd
    ON DATE(o.order_date) = dd.full_date
LEFT JOIN dim_payment dpay
    ON o.payment_method = dpay.payment_method
LEFT JOIN dim_order_status dos
    ON o.order_status = dos.order_status;
SELECT COUNT(*) AS total_fact_orders
FROM fact_orders;

SELECT
    SUM(customer_key IS NULL) AS missing_customer,
    SUM(product_key IS NULL) AS missing_product,
    SUM(date_key IS NULL) AS missing_date,
    SUM(payment_key IS NULL) AS missing_payment,
    SUM(status_key IS NULL) AS missing_status
FROM fact_orders;

SELECT
    order_id,
    order_date
FROM `1orders`
WHERE order_date IS NULL
   OR TRIM(order_date) = ''
   OR LOWER(TRIM(order_date)) = 'unknown'
   OR DATE(order_date) NOT IN (
       SELECT full_date FROM dim_date
   )
LIMIT 20;

SELECT COUNT(*) AS missing_order_dates
FROM `1orders`
WHERE order_date IS NULL
   OR TRIM(order_date) = '';
   
  #fact_customer_snapshot  
   
CREATE TABLE fact_customer_snapshot (
    snapshot_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_key INT,
    signup_date_key INT,
    last_purchase_date_key INT,
    analysis_date_key INT,
    total_orders INT,
    total_items_purchased INT,
    total_spend DECIMAL(12,2),
    average_order_value DECIMAL(12,2),
    return_count INT,
    complaint_count INT,
    average_review_rating DECIMAL(5,2),
    discount_usage_pct DECIMAL(5,2),
    churn_status VARCHAR(30),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (signup_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (last_purchase_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (analysis_date_key)
        REFERENCES dim_date(date_key)
);

DESCRIBE fact_customer_snapshot;

#customer data

INSERT INTO fact_customer_snapshot (
    customer_key,
    signup_date_key,
    last_purchase_date_key,
    analysis_date_key,
    total_orders,
    total_items_purchased,
    total_spend,
    average_order_value,
    return_count,
    complaint_count,
    average_review_rating,
    discount_usage_pct,
    churn_status
)
SELECT
    dc.customer_key,
    ds.date_key,
    dl.date_key,
    da.date_key,
    c.total_orders,
    c.total_items_purchased,
    c.total_spend_inr,
    c.average_order_value_inr,
    c.return_count,
    c.complaint_count,
    c.average_review_rating,
    c.discount_usage_pct,
    c.churn_status
FROM `1cust` c
LEFT JOIN dim_customer dc
    ON c.customer_id = dc.customer_id
LEFT JOIN dim_date ds
    ON c.signup_date = ds.full_date
LEFT JOIN dim_date dl
    ON c.last_purchase_date = dl.full_date
LEFT JOIN dim_date da
    ON c.analysis_date = da.full_date;
 SELECT COUNT(*) AS total_customers
FROM fact_customer_snapshot;   

SELECT
    customer_key,
    COUNT(*) AS record_count
FROM fact_customer_snapshot
GROUP BY customer_key
HAVING COUNT(*) > 1
LIMIT 10;

TRUNCATE TABLE fact_customer_snapshot;
SELECT COUNT(*) AS total_records
FROM fact_customer_snapshot;

#Validate customer snapshot
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_key) AS unique_customers,
    SUM(signup_date_key IS NULL) AS missing_signup_date,
    SUM(last_purchase_date_key IS NULL) AS missing_last_purchase_date,
    SUM(analysis_date_key IS NULL) AS missing_analysis_date,
    SUM(customer_key IS NULL) AS missing_customer_key
FROM fact_customer_snapshot;

#Validate fact_orders
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(customer_key IS NULL) AS missing_customer,
    SUM(product_key IS NULL) AS missing_product,
    SUM(date_key IS NULL) AS missing_date,
    SUM(payment_key IS NULL) AS missing_payment,
    SUM(status_key IS NULL) AS missing_status
FROM fact_orders;