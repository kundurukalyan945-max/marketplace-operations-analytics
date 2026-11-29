-- 05_commercial_analysis.sql
-- Analysis C: commercial performance
-- Item sales value = SUM(price) over item rows. Freight is reported separately. NOT profit.
-- Sales population = orders with status 'delivered' (97.28% of all item value).
-- Order volume counts every order placed, whatever its status.
-- Items are at item grain: count orders with COUNT(DISTINCT order_id), never COUNT(*).
-- Run with: mysql -u root -h 127.0.0.1 -P 3307 olist_analytics -t < sql/05_commercial_analysis.sql

USE olist_analytics;

-- 1. Orders placed per purchase month (all statuses)
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS purchase_month,
       COUNT(*) AS orders_count
FROM orders
GROUP BY purchase_month
ORDER BY purchase_month;

-- 2. Where the item value sits, by order status (reconciles to the full item totals)
SELECT o.order_status,
       COUNT(DISTINCT o.order_id) AS orders_with_items,
       COUNT(*) AS item_rows,
       ROUND(SUM(i.price), 2) AS item_sales_value,
       ROUND(SUM(i.freight_value), 2) AS freight_total
FROM orders o
INNER JOIN order_items i ON o.order_id = i.order_id
GROUP BY o.order_status
ORDER BY item_sales_value DESC;

-- 3. Top 10 categories by item sales value (delivered orders)
-- English name when available, otherwise the Portuguese name, otherwise 'unknown'.
SELECT COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.price), 2) AS item_sales_value,
       ROUND(100 * SUM(i.price) / SUM(SUM(i.price)) OVER (), 2) AS pct_of_total
FROM order_items i
INNER JOIN orders o ON i.order_id = o.order_id
LEFT JOIN products p ON i.product_id = p.product_id
LEFT JOIN product_category_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY item_sales_value DESC
LIMIT 10;
