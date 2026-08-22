SELECT
    COUNT(*) AS total_orders,
    SUM(unit_price * quantity) AS total_revenue,
    ROUND(AVG(unit_price * quantity), 2) AS avg_check
FROM ecom;