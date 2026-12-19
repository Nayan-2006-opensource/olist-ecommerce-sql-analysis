# Delivery Analysis
USE olist_database;
# q1 What percentage of delivered orders arrived after the estimated delivery date?
SELECT
(COUNT(CASE WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date) THEN order_id  END)
 * 100.0 / COUNT(order_id)) AS late_delivery_percentage
FROM olist_database.orders
WHERE order_status = 'delivered';

# Q2 What percentage of all orders were cancelled or marked unavailable?
SELECT
COUNT(CASE WHEN order_status IN ('canceled','unavailable') THEN order_id END) * 100.0 / COUNT(order_id) AS percentage
FROM olist_database.orders;


# q3 What is the average delivery time, in days, for each customer state?
SELECT t2.customer_state AS state,
ROUND(AVG(DATEDIFF(t1.order_delivered_customer_date,t1.order_purchase_timestamp)),2) AS avg_delivery_days
FROM olist_database.orders t1
INNER JOIN olist_database.customers t2
ON t1.customer_id=t2.customer_id
WHERE t1.order_status='delivered'
GROUP BY t2.customer_state
ORDER BY avg_delivery_days DESC;

# q4 How does the average review score differ between late and on-time deliveries?
SELECT CASE WHEN DATE(t1.order_delivered_customer_date)>DATE(t1.order_estimated_delivery_date) THEN 'Late' ELSE 'On Time' END AS delivery_status,
ROUND(AVG(t2.review_score),2) AS avg_review_score,
COUNT(t2.review_id) AS total_reviews
FROM olist_database.orders t1
INNER JOIN olist_database.order_reviews t2
ON t1.order_id=t2.order_id
WHERE t1.order_status='delivered'
AND t1.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;

