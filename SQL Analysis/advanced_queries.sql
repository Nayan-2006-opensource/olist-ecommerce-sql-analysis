#Advanced analysis

USE olist_database;
# q1 Which are the top 3 product categories by revenue in each state?
SELECT *
FROM
(SELECT product_category,states,revenue,
DENSE_RANK() OVER(PARTITION BY states ORDER BY revenue DESC) AS rnk
FROM
(SELECT t3.product_category_name AS product_category,
t4.customer_state AS states,
SUM(t2.price+t2.freight_value) AS revenue
FROM olist_database.orders t1
INNER JOIN olist_database.order_items t2
ON t1.order_id=t2.order_id
INNER JOIN olist_database.products t3
ON t2.product_id=t3.product_id
INNER JOIN olist_database.customers t4
ON t4.customer_id=t1.customer_id
WHERE t1.order_status='delivered'
GROUP BY t4.customer_state,t3.product_category_name)
AS t)  AS t5
WHERE rnk<=3
ORDER BY states,rnk;

# q2 What is the cumulative (running) revenue month by month?
SELECT month_name,
ROUND(monthly_revenue,2) AS monthly_revenue,
ROUND(SUM(monthly_revenue) OVER(ORDER BY month_name),2) AS running_revenue
FROM
(SELECT DATE_FORMAT(t1.order_purchase_timestamp,'%Y-%m') AS month_name,
SUM(t2.price+t2.freight_value) AS monthly_revenue
FROM olist_database.orders t1
INNER JOIN olist_database.order_items t2
ON t1.order_id=t2.order_id
WHERE t1.order_status='delivered'
GROUP BY DATE_FORMAT(t1.order_purchase_timestamp,'%Y-%m'))
AS t
ORDER BY month_name;

# q3 If customers are divided into four equal groups by total spend, what is the average spend of each group?
SELECT spend_group,
COUNT(*) AS total_customers,
ROUND(AVG(total_spend),2) AS avg_spend
FROM
(SELECT customer_unique_id,total_spend,
NTILE(4) OVER(ORDER BY total_spend DESC) AS spend_group
FROM
(SELECT t3.customer_unique_id,
SUM(t2.price+t2.freight_value) AS total_spend
FROM olist_database.orders t1
INNER JOIN olist_database.order_items t2
ON t1.order_id=t2.order_id
INNER JOIN olist_database.customers t3
ON t1.customer_id=t3.customer_id
WHERE t1.order_status='delivered'
GROUP BY t3.customer_unique_id)
AS t)
AS t4
GROUP BY spend_group
ORDER BY spend_group;

# q4 What is the revenue for each month, and what is its growth percentage compared with the previous month?
SELECT month_name,
ROUND(monthly_revenue,2) AS monthly_revenue,
ROUND((monthly_revenue-LAG(monthly_revenue) OVER(ORDER BY month_name))*100/LAG(monthly_revenue) OVER(ORDER BY month_name),2) AS growth_percentage
FROM
(SELECT DATE_FORMAT(t1.order_purchase_timestamp,'%Y-%m') AS month_name,
SUM(t2.price+t2.freight_value) AS monthly_revenue
FROM olist_database.orders t1
INNER JOIN olist_database.order_items t2
ON t1.order_id=t2.order_id
WHERE t1.order_status='delivered'
GROUP BY DATE_FORMAT(t1.order_purchase_timestamp,'%Y-%m'))
AS t
ORDER BY month_name;


