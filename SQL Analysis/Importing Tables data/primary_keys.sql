USE olist_database;


#customers_table
ALTER TABLE olist_database.customers ADD CONSTRAINT pk_customers PRIMARY KEY(customer_id);

#order_items table
ALTER TABLE olist_database.order_items ADD CONSTRAINT pk_order_items PRIMARY KEY(order_id,order_item_id);

#order_payments table
ALTER TABLE olist_database.order_payments ADD CONSTRAINT pk_order_payments PRIMARY KEY(order_id,payment_sequential);

#order_reviews table
ALTER TABLE olist_database.order_reviews ADD CONSTRAINT pk_order_reviews PRIMARY KEY(order_id,review_id);

#orders table
ALTER TABLE olist_database.orders ADD CONSTRAINT pk_orders PRIMARY KEY(order_id);

#products table
ALTER TABLE olist_database.products ADD CONSTRAINT pk_products PRIMARY KEY(product_id);

#sellers table
ALTER TABLE olist_database.sellers ADD CONSTRAINT pk_sellers PRIMARY KEY(seller_id);

#product_category_name_translation table
ALTER TABLE olist_database.product_category_name_translation ADD CONSTRAINT primary key(product_category_name);







