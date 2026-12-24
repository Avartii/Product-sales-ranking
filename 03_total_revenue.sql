-- STEP 3: Find the total revenue of each product.
-- Revenue = quantity x unit price

USE product_sales_ranking;

SELECT
    p.product_name,
    p.category,
    SUM(s.quantity * s.unit_price) AS total_revenue
FROM products p
JOIN sales s ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC, p.product_name;
