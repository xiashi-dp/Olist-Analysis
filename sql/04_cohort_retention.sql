-- Cohort 留存分析
WITH user_first_order AS (
    SELECT 
        c.customer_unique_id,
        MIN(o.order_purchase_timestamp) AS first_order_date,
        strftime('%Y-%m', MIN(o.order_purchase_timestamp)) AS cohort_month
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
user_orders AS (
    SELECT DISTINCT
        c.customer_unique_id,
        strftime('%Y-%m', o.order_purchase_timestamp) AS purchase_month
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
)
SELECT 
    uo.customer_unique_id,
    uf.cohort_month,
    uo.purchase_month,
    (CAST(strftime('%Y', uo.purchase_month) AS INTEGER) - CAST(strftime('%Y', uf.cohort_month) AS INTEGER)) * 12 
    + (CAST(strftime('%m', uo.purchase_month) AS INTEGER) - CAST(strftime('%m', uf.cohort_month) AS INTEGER)) AS month_offset
FROM user_orders uo
JOIN user_first_order uf ON uo.customer_unique_id = uf.customer_unique_id
ORDER BY uf.cohort_month, month_offset;
