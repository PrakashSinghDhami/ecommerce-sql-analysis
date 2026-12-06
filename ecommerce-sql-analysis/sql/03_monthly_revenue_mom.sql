-- Monthly revenue and month-over-month growth (delivered orders only)
WITH monthly AS (
  SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS month,
    SUM(p.payment_value) AS revenue,
    COUNT(DISTINCT o.order_id) AS orders
  FROM orders o
  JOIN order_payments p ON p.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01'  -- 2016 has very few orders and distorts growth %
  GROUP BY 1
)
SELECT
  month,
  ROUND(revenue, 2) AS revenue,
  orders,
  ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month), 1) AS mom_growth_pct
FROM monthly
ORDER BY month;
