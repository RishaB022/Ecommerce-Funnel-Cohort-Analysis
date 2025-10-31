-- E-commerce Funnel & Cohort Analysis 

-- 2. tables (typical Olist columns)
CREATE TABLE customers (
  customer_id VARCHAR(50) PRIMARY KEY,
  customer_unique_id VARCHAR(50),
  customer_zip_code_prefix VARCHAR(20),
  customer_city VARCHAR(100),
  customer_state VARCHAR(10)
);

CREATE TABLE orders (
  order_id VARCHAR(50) PRIMARY KEY,
  customer_id VARCHAR(50),
  order_status VARCHAR(50),
  order_purchase_timestamp DATETIME,
  order_approved_at DATETIME,
  order_delivered_carrier_date DATETIME,
  order_delivered_customer_date DATETIME,
  order_estimated_delivery_date DATETIME
);

CREATE TABLE order_items (
  order_id VARCHAR(50),
  order_item_id INT,
  product_id VARCHAR(50),
  seller_id VARCHAR(50),
  shipping_limit_date DATETIME,
  price DECIMAL(12,2),
  freight_value DECIMAL(12,2)
);

CREATE TABLE payments (
  order_id VARCHAR(50),
  payment_sequential INT,
  payment_type VARCHAR(50),
  payment_installments INT,
  payment_value DECIMAL(12,2)
);


CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g FLOAT,
    product_length_cm FLOAT,
    product_height_cm FLOAT,
    product_width_cm FLOAT
);



LOAD DATA LOCAL INFILE 'C:/Users/Risbha/Desktop/RISHA/Project/archive (3)/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state);

LOAD DATA LOCAL INFILE 'C:/Users/Risbha/Desktop/RISHA/Project/archive (3)/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date);

LOAD DATA LOCAL INFILE 'C:/Users/Risbha/Desktop/RISHA/Project/archive (3)/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value);

LOAD DATA LOCAL INFILE 'C:/Users/Risbha/Desktop/RISHA/Project/archive (3)/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, product_category_name, product_name_length, product_description_length, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm);


LOAD DATA LOCAL INFILE 'C:/Users/Risbha/Desktop/RISHA/Project/archive (3)/olist_order_payments_dataset.csv'
INTO TABLE payments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, payment_sequential, payment_type, payment_installments, payment_value);

SELECT
    COUNT(*) AS orders_placed,
    COUNT(CASE WHEN order_status IN ('shipped', 'delivered') THEN 1 END) AS orders_shipped,
    COUNT(CASE WHEN order_status = 'delivered' THEN 1 END) AS orders_delivered,
    COUNT(CASE WHEN order_status IN ('canceled', 'unavailable') THEN 1 END) AS orders_canceled,

    -- Conversion metrics
    ROUND((COUNT(CASE WHEN order_status IN ('shipped', 'delivered') THEN 1 END) / COUNT(*)) * 100, 2) AS shipping_rate,
    ROUND((COUNT(CASE WHEN order_status = 'delivered' THEN 1 END) / COUNT(*)) * 100, 2) AS delivery_rate,
    ROUND((COUNT(CASE WHEN order_status IN ('canceled', 'unavailable') THEN 1 END) / COUNT(*)) * 100, 2) AS cancellation_rate
FROM orders;


SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

CREATE TABLE order_summary AS
SELECT 
    o.order_id,
    o.customer_id,
    DATE(o.order_purchase_timestamp) AS order_date
FROM orders o
WHERE o.order_status = 'delivered';

CREATE TABLE customer_cohort AS
SELECT 
    customer_id,
    MIN(DATE_FORMAT(order_date, '%Y-%m')) AS cohort_month
FROM order_summary
GROUP BY customer_id;

CREATE TABLE cohort_purchases AS
SELECT 
    c.customer_id,
    c.cohort_month,
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month
FROM order_summary o
JOIN customer_cohort c ON o.customer_id = c.customer_id;

CREATE TABLE cohort_retention AS
SELECT
    cohort_month,
    order_month,
    COUNT(DISTINCT customer_id) AS active_customers
FROM cohort_purchases
GROUP BY cohort_month, order_month
ORDER BY cohort_month, order_month;

SELECT
    a.cohort_month,
    a.order_month,
    a.active_customers,
    ROUND(
        (a.active_customers / b.first_month_customers) * 100, 2
    ) AS retention_rate
FROM cohort_retention a
JOIN (
    SELECT cohort_month, MAX(active_customers) AS first_month_customers
    FROM cohort_retention
    GROUP BY cohort_month
) b
ON a.cohort_month = b.cohort_month
ORDER BY a.cohort_month, a.order_month;



