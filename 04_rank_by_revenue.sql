-- STEP 4: Rank the products by total revenue (highest = rank 1).
--
-- Bookshelf and Backpack have the same revenue, so you can see how
-- the three ranking functions treat a tie:
--   RANK()       gives 7, 7, 9   (same rank, then skips a number)
--   DENSE_RANK() gives 7, 7, 8   (same rank, no number skipped)
--   ROW_NUMBER() gives 7, 8, 9   (always a different number)

USE product_sales_ranking;

-- First get the total revenue of each product (same as step 3)
WITH product_revenue AS (
    SELECT
        p.product_name,
        SUM(s.quantity * s.unit_price) AS total_revenue
    FROM products p
    JOIN sales s ON s.product_id = p.product_id
    GROUP BY p.product_id, p.product_name
)
-- Then rank the products
SELECT
    product_name,
    total_revenue,
    RANK()       OVER (ORDER BY total_revenue DESC) AS revenue_rank,
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_dense_rank,
    ROW_NUMBER() OVER (ORDER BY total_revenue DESC, product_name) AS revenue_row_number
FROM product_revenue
ORDER BY revenue_row_number;
