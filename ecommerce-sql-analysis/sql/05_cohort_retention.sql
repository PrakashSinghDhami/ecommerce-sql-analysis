-- Monthly cohort retention: of customers whose FIRST order was in month X,
-- what % ordered again N months later?
WITH orders_c AS (
  SELECT c.customer_unique_id AS cust,
         strftime('%Y-%m', o.order_purchase_timestamp) AS order_month
  FROM orders o
  JOIN customers c ON c.customer_id = o.customer_id
),
first_order AS (
  SELECT cust, MIN(order_month) AS cohort_month
  FROM orders_c GROUP BY cust
),
activity AS (
  SELECT DISTINCT oc.cust, f.cohort_month, oc.order_month,
    (CAST(substr(oc.order_month,1,4) AS INT) * 12 + CAST(substr(oc.order_month,6,2) AS INT))
  - (CAST(substr(f.cohort_month,1,4) AS INT) * 12 + CAST(substr(f.cohort_month,6,2) AS INT)) AS month_number
  FROM orders_c oc
  JOIN first_order f ON f.cust = oc.cust
),
cohort_size AS (
  SELECT cohort_month, COUNT(*) AS cohort_users FROM first_order GROUP BY cohort_month
)
SELECT
  a.cohort_month,
  s.cohort_users,
  a.month_number,
  COUNT(DISTINCT a.cust) AS active_users,
  ROUND(100.0 * COUNT(DISTINCT a.cust) / s.cohort_users, 2) AS retention_pct
FROM activity a
JOIN cohort_size s ON s.cohort_month = a.cohort_month
WHERE a.month_number BETWEEN 0 AND 6
GROUP BY a.cohort_month, s.cohort_users, a.month_number
ORDER BY a.cohort_month, a.month_number;
