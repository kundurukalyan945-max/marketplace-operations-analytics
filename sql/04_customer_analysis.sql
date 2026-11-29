-- 04_customer_analysis.sql
-- Analysis B: customer experience
-- Review rule: one final review per order = the latest review_creation_date,
--   ties broken by review_answer_timestamp, then review_id.
-- Low rating = final score of 1 or 2.
-- Delivery population = status 'delivered' with both delivery dates present.
-- Late = delivered on a later calendar day than the estimated day.
-- Run with: mysql -u root -h 127.0.0.1 -P 3307 olist_analytics -t < sql/04_customer_analysis.sql

USE olist_analytics;

-- 1. Final review score distribution (one review per order)
WITH final_reviews AS (
  SELECT order_id, review_score,
         ROW_NUMBER() OVER (
           PARTITION BY order_id
           ORDER BY review_creation_date DESC, review_answer_timestamp DESC, review_id DESC
         ) AS rn
  FROM reviews
)
SELECT review_score, COUNT(*) AS orders_count
FROM final_reviews
WHERE rn = 1
GROUP BY review_score
ORDER BY review_score;

-- 2. Ratings for late vs on-time delivered orders
WITH final_reviews AS (
  SELECT order_id, review_score,
         ROW_NUMBER() OVER (
           PARTITION BY order_id
           ORDER BY review_creation_date DESC, review_answer_timestamp DESC, review_id DESC
         ) AS rn
  FROM reviews
),
delivery AS (
  SELECT order_id,
         DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date) AS is_late
  FROM orders
  WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL
)
SELECT d.is_late,
       COUNT(*) AS reviewed_orders,
       ROUND(AVG(r.review_score), 2) AS avg_score,
       ROUND(100 * AVG(r.review_score <= 2), 2) AS low_rating_pct
FROM delivery d
INNER JOIN final_reviews r ON d.order_id = r.order_id AND r.rn = 1
GROUP BY d.is_late
ORDER BY d.is_late;
