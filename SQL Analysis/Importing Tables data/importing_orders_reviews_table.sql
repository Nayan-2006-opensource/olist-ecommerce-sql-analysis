USE olist_database;

TRUNCATE TABLE order_reviews;



LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/orders_reviews_cleaned.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, review_comment_title,
 review_comment_message, review_creation_date, review_answer_timestamp);

SELECT COUNT(*) FROM order_reviews; #99224

SELECT * FROM order_reviews;

