-- RFM 用户价值分层
WITH user_stats AS (
    SELECT 
        c.customer_unique_id,
        CAST(julianday('2018-10-17') - julianday(MAX(o.order_purchase_timestamp)) AS INTEGER) AS Recency,
        COUNT(DISTINCT o.order_id) AS Frequency,
        ROUND(SUM(i.price), 2) AS Monetary
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items i ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT 
    CASE 
        WHEN Recency <= 90 AND Frequency >= 2 AND Monetary >= 200 THEN '高价值'
        WHEN Recency <= 90 THEN '潜力用户'
        WHEN Frequency >= 2 THEN '沉睡高价值'
        ELSE '低活跃/流失'
    END AS segment,
    COUNT(*) AS user_count,
    ROUND(AVG(Monetary), 2) AS avg_monetary,
    ROUND(AVG(Frequency), 1) AS avg_frequency
FROM user_stats
GROUP BY segment
ORDER BY avg_monetary DESC;
