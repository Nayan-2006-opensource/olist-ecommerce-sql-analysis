USE olist_database;

LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/sellers_cleaned.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(seller_id, seller_zip_code_prefix, seller_city, seller_state);
SELECT COUNT(*) AS total_rows FROM sellers;  # 3095 
SELECT * FROM sellers;