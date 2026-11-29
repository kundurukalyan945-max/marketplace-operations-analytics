-- 03_delivery_analysis.sql
-- Analysis A: delivery performance
-- Eligible order = status 'delivered' AND actual and estimated delivery dates both present.
-- Late = delivered on a later calendar day than the estimated day (DATE() removes clock time).
-- Run with: mysql -u root -h 127.0.0.1 -P 3307 olist_analytics -t < sql/03_delivery_analysis.sql

USE olist_analytics;

-- 1. Overall late-delivery rate
SELECT COUNT(*) AS eligible_orders,
       SUM(DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)) AS late_orders,
       ROUND(100 * SUM(DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)) / COUNT(*), 2) AS late_pct
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;

-- 2. Late-delivery rate by purchase month
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS purchase_month,
       COUNT(*) AS eligible_orders,
       SUM(DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)) AS late_orders,
       ROUND(100 * SUM(DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)) / COUNT(*), 2) AS late_pct
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY purchase_month
ORDER BY purchase_month;

-- 3. Late-delivery rate by customer state (states with at least 1,000 eligible orders)
SELECT c.customer_state,
       COUNT(*) AS eligible_orders,
       SUM(DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date)) AS late_orders,
       ROUND(100 * SUM(DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date)) / COUNT(*), 2) AS late_pct
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 1000
ORDER BY late_pct DESC;
