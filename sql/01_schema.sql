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
