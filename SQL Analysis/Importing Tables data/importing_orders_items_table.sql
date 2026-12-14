USE olist_database;
LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/orders_items_cleaned.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
);



SELECT COUNT(*) FROM order_items; #112650

SELECT * FROM order_items;
