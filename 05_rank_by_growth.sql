-- STEP 5: Rank the products by sales growth from 2024 to 2025.
-- Growth % = (this year - last year) / last year x 100

USE product_sales_ranking;

-- First get the revenue of each product in each year
WITH yearly_revenue AS (
    SELECT
        p.product_name,
        YEAR(s.sale_date) AS sale_year,
        SUM(s.quantity * s.unit_price) AS revenue
    FROM products p
    JOIN sales s ON s.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, YEAR(s.sale_date)
),
-- LAG() brings last year's revenue onto the same row as this year's
with_last_year AS (
    SELECT
        product_name,
        sale_year,
        revenue,
        LAG(revenue) OVER (PARTITION BY product_name ORDER BY sale_year) AS last_year_revenue
    FROM yearly_revenue
)
-- Then calculate the growth and rank it
SELECT
    product_name,
    last_year_revenue AS revenue_2024,
    revenue AS revenue_2025,
    ROUND((revenue - last_year_revenue) / last_year_revenue * 100, 2) AS growth_percent,
    RANK() OVER (ORDER BY (revenue - last_year_revenue) / last_year_revenue DESC) AS growth_rank
FROM with_last_year
WHERE sale_year = 2025
ORDER BY growth_rank;
