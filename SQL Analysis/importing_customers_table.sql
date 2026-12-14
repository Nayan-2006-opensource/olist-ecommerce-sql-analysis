USE olist_database;

LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/customers_cleaned.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
);

SELECT COUNT(*) AS total_no_of_rows FROM olist_database.customers; 
# 99441 rows 
SELECT * FROM customers;