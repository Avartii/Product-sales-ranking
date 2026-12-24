# Product Sales Ranking

A beginner SQL project that ranks products in two ways:

1. By **total sales revenue** (quantity x unit price)
2. By **sales growth** from 2024 to 2025: (2025 - 2024) / 2024 x 100

**Tool used:** MySQL 8.0 or newer (older versions do not have ranking functions)

**Data:** made-up sample data with 10 products and 100 sales

| Table | Columns |
|---|---|
| `products` | product_id, product_name, category |
| `sales` | sale_id, product_id, sale_date, quantity, unit_price |

## How to run

Open each file in MySQL Workbench and run them in this order:

| File | What it does |
|---|---|
| `01_create_tables.sql` | Creates the database and tables |
| `02_insert_data.sql` | Adds the sample data |
| `03_total_revenue.sql` | Finds the total revenue of each product |
| `04_rank_by_revenue.sql` | Ranks products by revenue |
| `05_rank_by_growth.sql` | Ranks products by growth |
| `06_final_ranking.sql` | Shows both ranks side by side |

To start again, run everything from file 01.

## SQL functions used

| Function | What it does |
|---|---|
| `SUM()` | Adds up values |
| `YEAR()` | Gets the year from a date |
| `ROUND()` | Rounds a number |
| `LAG()` | Gets the value from the previous row (here, last year) |
| `RANK()` | Ranks rows. Ties share a rank, then a number is skipped |
| `DENSE_RANK()` | Ranks rows. Ties share a rank, no number is skipped |
| `ROW_NUMBER()` | Gives every row a different number |

## Final result

| Product | Total revenue | Revenue rank | Growth % | Growth rank |
|---|---:|---:|---:|---:|
| Laptop | 2,200,000 | 1 | 20 | 7 |
| Smartphone | 2,000,000 | 2 | 50 | 3 |
| Office Chair | 570,000 | 3 | -10 | 9 |
| Headphones | 560,000 | 4 | 80 | 2 |
| Study Table | 552,000 | 5 | 30 | 5 |
| Running Shoes | 369,000 | 6 | 5 | 8 |
| Backpack | 360,000 | 7 | 100 | 1 |
| Bookshelf | 360,000 | 7 | -20 | 10 |
| Yoga Mat | 240,000 | 9 | 40 | 4 |
| Water Bottle | 225,000 | 10 | 25 | 6 |

Laptop earns the most money, but Backpack is growing the fastest.

## Charts

These charts show the result of `06_final_ranking.sql`. The number before each product is its rank.

![Bar chart of products ranked by total revenue](images/revenue_ranking.png)

![Bar chart of products ranked by sales growth from 2024 to 2025](images/growth_ranking.png)
