-- Business overview: size of the dataset and total revenue
SELECT
  COUNT(DISTINCT o.order_id)            AS total_orders,
  COUNT(DISTINCT c.customer_unique_id)  AS unique_customers,
  ROUND(SUM(p.payment_value), 2)        AS total_revenue,
  MIN(o.order_purchase_timestamp)       AS first_order,
  MAX(o.order_purchase_timestamp)       AS last_order
FROM orders o
JOIN customers c       ON c.customer_id = o.customer_id
JOIN order_payments p  ON p.order_id = o.order_id;
