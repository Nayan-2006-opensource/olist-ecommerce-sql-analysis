# Olist E-commerce SQL Analysis

End-to-end analysis of the Brazilian Olist e-commerce dataset: data assessment and cleaning in Python, a relational database in MySQL, and business questions answered with SQL.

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
- **MySQL**: database design and analysis queries

## Workflow

1. **Data assessment:** checked every table for missing values, duplicates, wrong data types and invalid values. Findings are in `documentation/data assesment/`.
2. **Data cleaning:** fixed the issues found and saved clean files to `datasets/cleaned_datasets/`. Steps are in `documentation/data cleaning/`.
3. **Database setup:** created the tables, loaded the cleaned CSVs, then added primary and foreign keys. Scripts are in `SQL Analysis/`.
4. **Analysis:** SQL queries for business questions (in progress).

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

## Repository Structure

```
datasets/
  originals/            raw Olist CSV files
  cleaned_datasets/     cleaned CSV files
documentation/
  data assesment/       assessment notebooks + summary
  data cleaning/        cleaning notebooks + summary
SQL Analysis/
  creating_tables.sql
  Importing Tables data/   load scripts, primary keys, foreign keys
```

## How to Run

1. Run the notebooks in `documentation/data cleaning/` (or use the files already in `cleaned_datasets/`).
2. In MySQL, enable local file loading: `SET GLOBAL local_infile = 1;`
3. Run `SQL Analysis/creating_tables.sql`.
4. Run the import scripts in `SQL Analysis/Importing Tables data/`. Change the file paths to match your machine.
5. Run `primary_keyies.sql`, then `foriegn_keyies.sql`.
6. Check each table with `SELECT COUNT(*) FROM table_name;` against the row counts above.

## Business Questions Answered

Queries and results will be added here, grouped as:

- Sales and revenue trends
- Product and category performance
- Seller performance
- Delivery performance
- Customer behaviour (repeat customers, RFM)
- Advanced analysis (window functions, CTEs)

## Key Insights

_To be added after the analysis queries are complete._

## Author

Nayan Samadhiya