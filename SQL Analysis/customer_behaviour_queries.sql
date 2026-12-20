#  Customer Behavior
USE olist_database;

# q1  customers who have placed more than one order (repeat customers)?
SELECT t1.customer_unique_id AS id,
COUNT(DISTINCT t2.order_id) AS no_of_orders
FROM olist_database.customers t1
INNER JOIN olist_database.orders t2
ON t1.customer_id=t2.customer_id
GROUP BY t1.customer_unique_id
HAVING no_of_orders>1
ORDER BY no_of_orders DESC;

# q2 Who are the top 10 customers by total spend?
SELECT t1.customer_unique_id AS cust_id ,
SUM(t3.payment_value) AS spend
FROM olist_database.customers t1
INNER JOIN olist_database.orders t2
ON t1.customer_id=t2.customer_id
INNER JOIN olist_database.order_payments t3
ON t2.order_id=t3.order_id
GROUP BY t1.customer_unique_id
ORDER BY spend DESC
LIMIT 10;

# q3 How do the number of payment installments and the order value relate to each other?
SELECT payment_installments,
COUNT(DISTINCT order_id) AS total_orders,
AVG(payment_value) AS avg_payment_value
FROM olist_database.order_payments
GROUP BY payment_installments
ORDER BY payment_installments;

# Q4 Avg order value
SELECT AVG(total) AS avg_order_value FROM
(SELECT t2.order_id,SUM(t1.price+t1.freight_value) AS total
FROM olist_database.order_items t1
INNER JOIN olist_database.orders t2
ON t1.order_id=t2.order_id
WHERE t2.order_status='delivered'
GROUP BY t2.order_id)
AS t;

# Median delivered order value (Q4 companion metric)
SELECT ROUND(AVG(order_value), 2) AS median_order_value
FROM (
    SELECT order_value,
           ROW_NUMBER() OVER (ORDER BY order_value) AS row_num,
           COUNT(*) OVER () AS total_rows
    FROM (
        SELECT t2.order_id,
               SUM(t1.price + t1.freight_value) AS order_value
        FROM olist_database.order_items t1
        INNER JOIN olist_database.orders t2
            ON t1.order_id = t2.order_id
        WHERE t2.order_status = 'delivered'
        GROUP BY t2.order_id
    ) AS delivered_order_values
) AS ranked_order_values
WHERE row_num IN (
    FLOOR((total_rows + 1) / 2),
    FLOOR((total_rows + 2) / 2)
);
