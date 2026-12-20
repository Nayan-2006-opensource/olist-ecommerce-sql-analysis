USE olist_database;

SET SESSION sql_mode = '';
SET SQL_SAFE_UPDATES = 0;

UPDATE orders SET order_approved_at = NULL
WHERE order_approved_at = '0000-00-00 00:00:00';

UPDATE orders SET order_delivered_carrier_date = NULL
WHERE order_delivered_carrier_date = '0000-00-00 00:00:00';

UPDATE orders SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = '0000-00-00 00:00:00';

SET SQL_SAFE_UPDATES = 1;



# orders -> customers
ALTER TABLE olist_database.orders
ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES olist_database.customers(customer_id);

# order_items -> orders, products, sellers
ALTER TABLE olist_database.order_items
ADD CONSTRAINT fk_items_orders FOREIGN KEY (order_id) REFERENCES olist_database.orders(order_id);

ALTER TABLE olist_database.order_items
ADD CONSTRAINT fk_items_products FOREIGN KEY (product_id) REFERENCES olist_database.products(product_id);

ALTER TABLE olist_database.order_items
ADD CONSTRAINT fk_items_sellers FOREIGN KEY (seller_id) REFERENCES olist_database.sellers(seller_id);

# order_payments -> orders
ALTER TABLE olist_database.order_payments
ADD CONSTRAINT fk_payments_orders FOREIGN KEY (order_id) REFERENCES olist_database.orders(order_id);

# order_reviews -> orders
ALTER TABLE olist_database.order_reviews
ADD CONSTRAINT fk_reviews_orders FOREIGN KEY (order_id) REFERENCES olist_database.orders(order_id);









SELECT COUNT(*) FROM orders WHERE order_delivered_customer_date IS NULL;  # 2965 

SELECT TABLE_NAME, CONSTRAINT_NAME
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'olist_database' AND CONSTRAINT_TYPE = 'FOREIGN KEY';  # 6 rows 


USE olist_database;

ALTER TABLE orders
  MODIFY order_approved_at DATETIME NULL,
  MODIFY order_delivered_carrier_date DATETIME NULL,
  MODIFY order_delivered_customer_date DATETIME NULL;

SET SESSION sql_mode = '';
SET SQL_SAFE_UPDATES = 0;

UPDATE orders SET order_approved_at = NULL WHERE order_approved_at = '0000-00-00 00:00:00';
UPDATE orders SET order_delivered_carrier_date = NULL WHERE order_delivered_carrier_date = '0000-00-00 00:00:00';
UPDATE orders SET order_delivered_customer_date = NULL WHERE order_delivered_customer_date = '0000-00-00 00:00:00';

SET SQL_SAFE_UPDATES=1;
SELECT
  SUM(order_approved_at IS NULL) AS approved_null,                 -- 160
  SUM(order_delivered_carrier_date IS NULL) AS carrier_null,       -- 1783
  SUM(order_delivered_customer_date IS NULL) AS customer_null      -- 2965
FROM orders;