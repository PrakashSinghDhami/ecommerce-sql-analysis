-- Does late delivery hurt customer reviews?
WITH d AS (
  SELECT o.order_id,
    CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late' ELSE 'On time' END AS delivery,
    AVG(r.review_score) AS review_score
  FROM orders o
  JOIN order_reviews r ON r.order_id = o.order_id
  WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
  GROUP BY o.order_id, delivery
)
SELECT
  delivery,
  COUNT(*) AS orders,
  ROUND(AVG(review_score), 2) AS avg_review_score,
  ROUND(100.0 * SUM(CASE WHEN review_score <= 2 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_bad_reviews
FROM d
GROUP BY delivery;
