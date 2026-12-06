-- Simple RFM-style customer segments (Recency, Frequency, Monetary)
WITH cust AS (
  SELECT c.customer_unique_id AS cust,
         MAX(o.order_purchase_timestamp) AS last_order,
         COUNT(DISTINCT o.order_id) AS frequency,
         SUM(p.payment_value) AS monetary
  FROM orders o
  JOIN customers c ON c.customer_id = o.customer_id
  JOIN order_payments p ON p.order_id = o.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
),
scored AS (
  SELECT *,
    NTILE(4) OVER (ORDER BY last_order) AS r_score,
    NTILE(4) OVER (ORDER BY monetary)   AS m_score
  FROM cust
)
SELECT
  CASE
    WHEN frequency > 1 AND r_score >= 3 THEN 'Loyal / Active'
    WHEN frequency > 1 THEN 'Repeat but lapsing'
    WHEN r_score >= 3 AND m_score >= 3 THEN 'New high-value'
    WHEN r_score <= 2 THEN 'One-time, lapsed'
    ELSE 'One-time, recent'
  END AS segment,
  COUNT(*) AS customers,
  ROUND(AVG(monetary), 2) AS avg_spend
FROM scored
GROUP BY segment
ORDER BY customers DESC;
