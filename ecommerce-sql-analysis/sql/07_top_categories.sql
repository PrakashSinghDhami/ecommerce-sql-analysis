-- Top 10 product categories by revenue, with share of total (window functions)
WITH cat AS (
  SELECT COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
         SUM(i.price) AS revenue,
         COUNT(DISTINCT i.order_id) AS orders
  FROM order_items i
  JOIN products p ON p.product_id = i.product_id
  LEFT JOIN product_category_name_translation t ON t.product_category_name = p.product_category_name
  GROUP BY 1
)
SELECT
  RANK() OVER (ORDER BY revenue DESC) AS rnk,
  category,
  ROUND(revenue, 2) AS revenue,
  orders,
  ROUND(100.0 * revenue / SUM(revenue) OVER (), 2) AS revenue_share_pct
FROM cat
ORDER BY revenue DESC
LIMIT 10;
