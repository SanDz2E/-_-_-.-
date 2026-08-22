SELECT
    product_category,
    COUNT(*) AS orders_count,
    SUM(unit_price * quantity) AS total_revenue,
    ROUND(AVG(unit_price * quantity), 2) AS avg_check
FROM ecom
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 6;
