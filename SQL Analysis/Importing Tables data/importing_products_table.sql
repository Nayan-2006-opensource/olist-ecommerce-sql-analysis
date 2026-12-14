USE olist_database;

LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/products_cleaned.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(product_id, product_category_name, @a, @b, @c, @d, @e, @f, @g)
SET product_name_lenght = NULLIF(@a, ''),
    product_description_lenght = NULLIF(@b, ''),
    product_photos_qty = NULLIF(@c, ''),
    product_weight_g = NULLIF(@d, ''),
    product_length_cm = NULLIF(@e, ''),
    product_height_cm = NULLIF(@f, ''),
    product_width_cm = NULLIF(@g, '');
    
    
    
    
SELECT COUNT(*) AS total_rows FROM products;  # 32951
SELECT * FROM products;