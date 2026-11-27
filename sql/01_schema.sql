-- 01_schema.sql
-- Creates the project database and the orders table.
-- Run with: mysql -u root -h 127.0.0.1 -P 3307 < sql/01_schema.sql

CREATE DATABASE IF NOT EXISTS olist_analytics;
USE olist_analytics;

CREATE TABLE IF NOT EXISTS orders (
  order_id CHAR(32) PRIMARY KEY,
  customer_id CHAR(32),
  order_status VARCHAR(20),
  order_purchase_timestamp DATETIME,
  order_approved_at DATETIME,
  order_delivered_carrier_date DATETIME,
  order_delivered_customer_date DATETIME,
  order_estimated_delivery_date DATETIME
);

CREATE TABLE IF NOT EXISTS customers (
  customer_id CHAR(32) PRIMARY KEY,
  customer_unique_id CHAR(32),
  customer_zip_code_prefix CHAR(5),
  customer_city VARCHAR(50),
  customer_state CHAR(2)
);

CREATE TABLE IF NOT EXISTS order_items (
  order_id CHAR(32),
  order_item_id TINYINT UNSIGNED,
  product_id CHAR(32),
  seller_id CHAR(32),
  shipping_limit_date DATETIME,
  price DECIMAL(10,2),
  freight_value DECIMAL(10,2),
  PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE IF NOT EXISTS reviews (
  review_id CHAR(32),
  order_id CHAR(32),
  review_score TINYINT UNSIGNED,
  review_creation_date DATETIME,
  review_answer_timestamp DATETIME,
  PRIMARY KEY (review_id, order_id)
);

CREATE TABLE IF NOT EXISTS products (
  product_id CHAR(32) PRIMARY KEY,
  product_category_name VARCHAR(60),
  product_name_lenght SMALLINT UNSIGNED,
  product_description_lenght SMALLINT UNSIGNED,
  product_photos_qty TINYINT UNSIGNED,
  product_weight_g INT UNSIGNED,
  product_length_cm SMALLINT UNSIGNED,
  product_height_cm SMALLINT UNSIGNED,
  product_width_cm SMALLINT UNSIGNED
);

CREATE TABLE IF NOT EXISTS product_category_translation (
  product_category_name VARCHAR(60) PRIMARY KEY,
  product_category_name_english VARCHAR(60)
);
