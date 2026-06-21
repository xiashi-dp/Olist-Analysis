-- 品类销售额排行
SELECT 
    COALESCE(t.product_category_name_english, p.product_category_name) AS category,
    ROUND(SUM(i.price), 2) AS sales,
    COUNT(DISTINCT i.order_id) AS orders,
    ROUND(SUM(i.price) * 100.0 / SUM(SUM(i.price)) OVER(), 2) AS sales_pct
FROM order_items i
JOIN products p ON i.product_id = p.product_id
LEFT JOIN category_translation t ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY sales DESC
LIMIT 15;
