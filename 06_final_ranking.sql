-- STEP 6: Final result. Show both ranks side by side.

USE product_sales_ranking;

-- Get total, 2024 and 2025 revenue for each product.
-- CASE adds up only the sales from the year we want.
WITH product_revenue AS (
    SELECT
        p.product_name,
        SUM(s.quantity * s.unit_price) AS total_revenue,
        SUM(CASE WHEN YEAR(s.sale_date) = 2024 THEN s.quantity * s.unit_price ELSE 0 END) AS revenue_2024,
        SUM(CASE WHEN YEAR(s.sale_date) = 2025 THEN s.quantity * s.unit_price ELSE 0 END) AS revenue_2025
    FROM products p
    JOIN sales s ON s.product_id = p.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT
    product_name,
    total_revenue,
    RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
    ROUND((revenue_2025 - revenue_2024) / revenue_2024 * 100, 2) AS growth_percent,
    RANK() OVER (ORDER BY (revenue_2025 - revenue_2024) / revenue_2024 DESC) AS growth_rank
FROM product_revenue
ORDER BY revenue_rank, growth_rank;
