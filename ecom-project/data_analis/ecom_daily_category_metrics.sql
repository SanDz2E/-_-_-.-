WITH daily_revenue AS (
    SELECT
        order_date,
        product_category,
        SUM(unit_price * quantity) AS daily_category_revenue
    FROM ecom
    GROUP BY order_date, product_category
)
SELECT
    order_date,
    product_category,
    daily_category_revenue,
    SUM(daily_category_revenue) OVER (PARTITION BY product_category ORDER BY order_date) AS cumulative_total_revenue,
    ROUND(
        100.0 * daily_category_revenue / NULLIF(SUM(daily_category_revenue) OVER (), 0),
        2
    ) AS category_share_percent
FROM daily_revenue
ORDER BY order_date, daily_category_revenue DESC;
