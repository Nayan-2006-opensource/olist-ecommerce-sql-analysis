USE olist_database;


LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/orders_cleaned.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
);

SELECT COUNT(*) AS total_rows FROM orders; #99441
SELECT * FROM orders;