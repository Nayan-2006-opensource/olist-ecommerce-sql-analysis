# Olist E-commerce SQL Analysis

End-to-end analysis of the Brazilian Olist e-commerce dataset: data assessment and cleaning in Python, a relational database in MySQL, and 24 business questions answered with SQL.

## Project Goal

Understand how the marketplace performs across sales, products, sellers, customers and delivery, and find what affects customer satisfaction.

## Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle), covering about 100k orders from 2016 to 2018.

| Table | Rows (cleaned) | What it holds |
|---|---|---|
| customers | 99,441 | Customer ID, city, state, ZIP |
| geolocation | 720,370 | ZIP code to latitude / longitude |
| sellers | 3,095 | Seller ID, city, state, ZIP |
| products | 32,951 | Category and product size / weight |
| product_category_name_translation | 71 | Portuguese to English category names |
| orders | 99,441 | Order status and all timestamps |
| order_items | 112,650 | Products, sellers, price and freight per order |
| order_payments | 103,886 | Payment type, installments, value |
| order_reviews | 99,224 | Review score and comments |

## Tools

- **Python** (pandas, Jupyter Notebook): assessment and cleaning
- **MySQL**: database design and analysis
- **SQL concepts used:** multi-table joins, aggregation, subqueries, `CASE WHEN`, date functions, window functions (`LAG`, `DENSE_RANK`, `NTILE`, running totals)

## Workflow

1. **Data assessment:** checked every table for missing values, duplicates, wrong data types and invalid values.
2. **Data cleaning:** fixed the issues found and saved clean files to `datasets/cleaned_datasets/`.
3. **Database setup:** created the tables, loaded the cleaned CSVs, then added primary and foreign keys.
4. **Analysis:** 24 SQL queries on sales, products, sellers, delivery and customers.

### Key cleaning decisions

- ZIP codes are kept as text with 5 digits so leading zeros are not lost (for example `01151`, not `1151`).
- Duplicate rows in `geolocation` were removed (1,000,163 to 720,370 rows).
- Dates that are genuinely missing (for example orders not yet delivered) are stored as `NULL`, not filled with fake values.
- Missing product categories and review comments are marked as `N/A`.

## Database Structure

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--o{ order_items : contains
    orders ||--o{ order_payments : paid_by
    orders ||--o{ order_reviews : reviewed_in
    products ||--o{ order_items : sold_as
    sellers ||--o{ order_items : sold_by
    product_category_name_translation ||--o{ products : translates
```

Primary keys:

- `customers (customer_id)`
- `orders (order_id)`
- `products (product_id)`
- `sellers (seller_id)`
- `order_items (order_id, order_item_id)`
- `order_payments (order_id, payment_sequential)`
- `order_reviews (order_id, review_id)`
- `product_category_name_translation (product_category_name)`

Foreign keys link `orders` to `customers`, and `order_items`, `order_payments` and `order_reviews` to `orders`. `order_items` also links to `products` and `sellers`.

## Metric Definitions

These rules are used consistently in every query.

| Term | Definition |
|---|---|
| Revenue | `price + freight_value` from `order_items`, for delivered orders. Payment questions use `payment_value`. |
| Customer | `customer_unique_id` (the real person). `customer_id` is created per order, so it is not used for counting customers. |
| Late delivery | Delivery date is after the estimated delivery date (compared by date). |
| Delivery questions | Only delivered orders with a delivery date. |

## Key Insights

1. **Late deliveries are associated with lower review scores.** On-time orders average 4.29 stars, compared with 2.27 for late orders. This is an association; the analysis does not establish that delivery delay alone caused the lower scores.
2. **Growth has stalled.** Revenue rose through 2017 and peaked in Nov 2017 (Black Friday), then stayed flat at about 1.0 to 1.13 million a month in 2018.
3. **Orders are concentrated in São Paulo,** which has 42% of all orders and the fastest delivery (8.7 days). Northern states wait about 3 times longer (Roraima 29.3 days).
4. **Customer retention is very low.** Only 3.12% of customers ordered more than once.
5. **A quarter of customers bring most of the revenue.** The top 25% by spend generate about 59% of revenue and spend about 9 times more than the bottom 25%.

## Query-wise Insights

### A. Sales and Revenue

**Q1. Platform totals:** 96,478 delivered orders, 93,358 unique customers, 2,970 sellers and about 15.42 million in revenue.

**Q2. Order status:** 97% of orders were delivered. 1,107 orders are still marked "shipped", and cancelled (625) and unavailable (609) orders are very few.

**Q3. Orders by customer state:** São Paulo has the highest order count, followed by other major states. This query groups orders by customer state and returns the top 10 states.

**Q4. Payment types:** Credit cards account for 78% of payment value and boleto for 18%. Some orders use more than one payment type, so payment-type order counts can add up to more than the number of distinct orders.

**Q5. Review scores:** 57.8% of reviews are 5 stars and 77% are 4 or 5 stars. 1-star reviews (11.5%) are much more common than 2-star reviews (3.2%).

**Q6. Orders per month:** Orders grew through 2017 and peaked in Nov 2017 at 7,544. In 2018 they stayed at about 6,000 to 7,000 a month. Late 2016 and Sep to Oct 2018 are incomplete months. Results are sorted in calendar order within each year.

**Q7. Revenue per year:** Revenue was about 46.7 thousand in 2016, 6.92 million in 2017 and 8.45 million in 2018. The 2018 data ends around August, so its total covers fewer months than 2017.

### B. Products and Sellers

**Q8. Top categories:** Health & beauty (9.2% of revenue), watches & gifts (8.2%) and bed, bath & table (7.9%) lead. The top 10 categories bring in 62%.

**Q9. Top sellers:** The top seller earns only 1.6% of revenue (247,007) and the top 10 sellers 12.9%, so the platform does not depend on one seller.

**Q10. Price and freight by category:** `pcs` has the highest average price (1,098) with freight at about 4% of it. In cheap categories such as `flores`, freight is about 44% of the price.

**Q11. Lowest average review by category:** The query deduplicates each order-category-review combination and includes only categories with at least 100 order-category reviews. Office furniture has the lowest average (3.49), followed by men's fashion (3.64) and `telefonia_fixa` (3.68). Review scores are recorded at the order level, so these are order-review averages associated with categories, not independent product ratings.

**Q12. Sellers with most late deliveries:** The top seller has 172 late orders out of 1,772 (9.7%). Big sellers lead the count because they ship more, so a late-delivery rate is a useful next step.

### C. Delivery

**Q13. Late deliveries:** 6.77% of delivered orders (6,534) arrived late, so about 93% arrived on time or early.

**Q14. Delivery time by state:** The average is 12.5 days. São Paulo is fastest (8.7 days) and Roraima (29.3), Amapá (27.2) and Amazonas (26.4) are slowest.

**Q15. Late vs on-time reviews:** On-time orders average 4.29 stars and late orders 2.27. This shows an association between late delivery and lower review scores; it does not prove causation.

**Q16. Cancelled or unavailable:** Only 1.24% of orders (1,234), so order failure is rare.

### D. Customers

**Q17. Repeat customers:** Only 3.12% of customers (2,997 of 96,096) ordered more than once.

**Q18. Average order value:** The average delivered order value is 159.83 and the median is 105.28. The median is calculated separately in the customer behaviour SQL script; a few large orders pull the average above the median.

**Q19. Top customers:** The biggest customer recorded 13,664.08 in payment value. The top 10 customers together account for 0.46% of total recorded payment value.

**Q20. Installments and payment value:** The query compares the average `payment_value` per payment record across installment counts. It does not calculate total order value per order or filter specifically to credit-card payments, so the results should not be described as a relationship between credit-card installments and order value.

### E. Advanced Analysis

**Q21. Monthly revenue growth:** Revenue grew from 127k in Jan 2017 to 751k in Oct 2017, jumped 53.6% in Nov 2017 and fell 26.9% in Dec. In 2018 growth is close to zero. The 2016 percentages are meaningless because of the tiny base.

**Q22. Top 3 categories per customer state:** In São Paulo the top 3 are bed, bath & table, health & beauty and watches & gifts. In Rio de Janeiro, watches & gifts is first. Small states have very small revenue.

**Q23. Running revenue:** Cumulative revenue passes 6.1 million by Nov 2017 and reaches 15.42 million by Aug 2018.

**Q24. Customer spend groups:** The four groups (by `NTILE`) average 393, 141, 84 and 44 in spend. The top group brings in about 59% of revenue.

## Repository Structure

```
datasets/
  originals/            raw Olist CSV files
  cleaned_datasets/     cleaned CSV files
documentation/
  data assesment/       assessment notebooks + summary
  data cleaning/        cleaning notebooks + summary
SQL Analysis/           table creation, import scripts, keys, analysis queries
```

## How to Run

1. Run the cleaning notebooks (or use the files already in `cleaned_datasets/`).
2. In MySQL, enable local file loading: `SET GLOBAL local_infile = 1;`
3. Create the tables, then run the import scripts. Change the file paths to match your machine.
4. Run the primary key script, then the foreign key script.
5. Check each table with `SELECT COUNT(*) FROM table_name;` against the row counts above.
6. Run the analysis queries.

## Author

Nayan Samadhiya