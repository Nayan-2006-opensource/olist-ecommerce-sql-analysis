# Sales and Revenue Queries


USE olist_database;

# q1 What are the total number of orders, customers and sellers, and the total revenue, on the platform
SELECT COUNT(DISTINCT t1.customer_unique_id) AS total_no_of_customers ,
COUNT(DISTINCT t2.order_id) AS total_orders,
COUNT(DISTINCT t3.seller_id) AS total_sellers,
SUM(t3.price+t3.freight_value) AS total_revenue FROM 
olist_database.customers t1
INNER JOIN olist_database.orders t2
ON t1.customer_id=t2.customer_id
INNER JOIN olist_database.order_items t3
ON t2.order_id=t3.order_id
WHERE
t2.order_status='delivered';

# q2 How many orders falls under each  order status
SELECT order_status,COUNT(order_id) AS total_count FROM olist_database.orders
GROUP BY order_status;

#  q3 Which 10 customer states generated the highest number of orders?
SELECT t2.customer_state AS state,COUNT(DISTINCT t1.order_id) AS total_orders
FROM olist_database.orders t1
INNER JOIN olist_database.customers t2
ON t1.customer_id=t2.customer_id
GROUP BY t2.customer_state
ORDER BY total_orders DESC
LIMIT 10;

# q4 How many orders and how much revenue came from each payment type?
SELECT payment_type,SUM(payment_value),COUNT(DISTINCT order_id) FROM
olist_database.order_payments
GROUP BY payment_type;

 # q5 How are the review scores (1 to 5 stars) distributed?
SELECT review_score,COUNT(review_id) AS frequency FROM olist_database.order_reviews
GROUP BY review_score
ORDER BY frequency DESC;



# q6 How many orders were placed in each month of each year?
SELECT MONTHNAME(order_purchase_timestamp) AS month_name ,
YEAR(order_purchase_timestamp) AS year_name,
COUNT(order_id) AS total_orders
FROM olist_database.orders
GROUP BY YEAR(order_purchase_timestamp), MONTH(order_purchase_timestamp), MONTHNAME(order_purchase_timestamp)
ORDER BY year_name DESC, MONTH(order_purchase_timestamp) ASC;



# q7 What was the total revenue in each year?
SELECT YEAR(t2.order_purchase_timestamp) AS year_name,SUM(t1.price+t1.freight_value) AS total_revenue
FROM olist_database.order_items t1
INNER JOIN olist_database.orders t2
ON t1.order_id=t2.order_id
WHERE t2.order_status='delivered'
GROUP BY YEAR(t2.order_purchase_timestamp)
ORDER BY total_revenue DESC;


































