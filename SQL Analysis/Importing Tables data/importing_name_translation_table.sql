USE olist_database;
LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/name_translation_cleaned.csv'
INTO TABLE product_category_name_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_category_name,
    product_category_name_english
);


SELECT COUNT(*) AS total_rows FROM olist_database.product_category_name_translation; #71 
SELECT * FROM olist_database.product_category_name_translation;