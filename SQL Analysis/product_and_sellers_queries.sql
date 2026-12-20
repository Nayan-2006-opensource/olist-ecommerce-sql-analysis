USE olist_database;

# q1 Which 10 product categories generated the highest revenue? Show the English category names
SELECT t2.product_category_name AS product_category,
t1.product_category_name_english AS name_in_english,
SUM(t3.price+t3.freight_value) AS revenue
FROM olist_database.product_category_name_translation t1
INNER JOIN olist_database.products t2
ON t1.product_category_name=t2.product_category_name
INNER JOIN olist_database.order_items t3
ON t2.product_id=t3.product_id
INNER JOIN olist_database.orders t4
ON t3.order_id=t4.order_id
WHERE t4.order_status='delivered'
GROUP BY t2.product_category_name,t1.product_category_name_english
ORDER BY revenue DESC
LIMIT 10;

# q2 Which 10 sellers generated the highest revenue?
SELECT t1.seller_id AS sellers,SUM(t1.price+t1.freight_value) AS revenue
FROM olist_database.order_items t1
INNER JOIN olist_database.orders t2
ON t1.order_id=t2.order_id
WHERE t2.order_status='delivered'
GROUP BY t1.seller_id
ORDER BY revenue DESC
LIMIT 10;

# q3 What are the average price and the average freight value for each product category?
SELECT t1.product_category_name AS product_category,
AVG(t2.price) AS avg_price,
AVG(t2.freight_value) AS avg_freight_value
FROM olist_database.products t1
INNER JOIN olist_database.order_items t2
ON t1.product_id=t2.product_id
GROUP BY t1.product_category_name
ORDER BY avg_price DESC;

# q4 Which product categories have the lowest average review score?
# Deduplicate each order-category-review combination and retain categories with at least 100 order-category reviews.
SELECT product_category,
       ROUND(AVG(review_score), 2) AS avg_review,
       COUNT(*) AS review_count
FROM (
    SELECT DISTINCT
           t1.order_id,
           t3.product_category_name AS product_category,
           t1.review_score
    FROM olist_database.order_reviews t1
    INNER JOIN olist_database.order_items t2
        ON t1.order_id = t2.order_id
    INNER JOIN olist_database.products t3
        ON t2.product_id = t3.product_id
) AS order_category_reviews
GROUP BY product_category
HAVING COUNT(*) >= 100
ORDER BY avg_review ASC;

# q5  top 10 sellers having the highest no of late deliveries?
SELECT t2.seller_id,COUNT( DISTINCT t1.order_id) AS late_deliveries_count FROM olist_database.orders  t1
INNER JOIN olist_database.order_items t2
ON t1.order_id=t2.order_id
WHERE DATE(order_delivered_customer_date)>DATE(order_estimated_delivery_date)
GROUP BY t2.seller_id
ORDER BY late_deliveries_count DESC
LIMIT 10;


















