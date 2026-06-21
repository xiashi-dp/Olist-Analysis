-- 月度 GMV 趋势
SELECT 
    strftime('%Y-%m', o.order_purchase_timestamp) AS ym,
    ROUND(SUM(i.price), 2) AS GMV,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(AVG(i.price), 2) AS avg_order_value
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY ym
ORDER BY ym;
