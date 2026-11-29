-- 02_data_quality.sql
-- Data-quality checks on the loaded Olist tables.
-- Run with: mysql -u root -h 127.0.0.1 -P 3307 olist_analytics -t < sql/02_data_quality.sql

USE olist_analytics;

-- 1. Row counts. Expected: orders 99441, customers 99441, order_items 112650,
--    reviews 99224, products 32951, product_category_translation 71
SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'product_category_translation', COUNT(*) FROM product_category_translation;

-- 2. Orphan keys. Expected: 0 for every relationship
SELECT 'order_items -> orders' AS relationship, COUNT(*) AS orphans
FROM order_items i LEFT JOIN orders o ON i.order_id = o.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'order_items -> products', COUNT(*)
FROM order_items i LEFT JOIN products p ON i.product_id = p.product_id
WHERE p.product_id IS NULL
UNION ALL
SELECT 'reviews -> orders', COUNT(*)
FROM reviews r LEFT JOIN orders o ON r.order_id = o.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'orders -> customers', COUNT(*)
FROM orders o LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 3. Impossible date orderings. Observed: 166 carrier-before-purchase, 23 delivered-before-carrier,
--    0 elsewhere. The carrier date is not used by any delivery metric.
SELECT
  SUM(order_approved_at < order_purchase_timestamp) AS approved_before_purchase,
  SUM(order_delivered_carrier_date < order_purchase_timestamp) AS shipped_before_purchase,
  SUM(order_delivered_customer_date < order_purchase_timestamp) AS delivered_before_purchase,
  SUM(order_delivered_customer_date < order_delivered_carrier_date) AS delivered_before_shipped,
  SUM(order_estimated_delivery_date < order_purchase_timestamp) AS estimate_before_purchase,
  MIN(order_purchase_timestamp) AS first_purchase,
  MAX(order_purchase_timestamp) AS last_purchase
FROM orders;

-- 4. Status vs delivery date. Observed: 8 delivered without a date, 6 not delivered with a date.
--    This is why eligibility is defined by the dates, not by status alone.
SELECT
  SUM(order_status = 'delivered' AND order_delivered_customer_date IS NULL) AS delivered_without_date,
  SUM(order_status <> 'delivered' AND order_delivered_customer_date IS NOT NULL) AS not_delivered_with_date
FROM orders;
