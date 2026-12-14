USE olist_database;

LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/orders_payments_cleaned.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
);

SELECT COUNT(*) AS total_rows FROM order_payments;   # 103886

SELECT * FROM order_payments;