CREATE SCHEMA IF NOT EXISTS ecommerce_lab;
CREATE TABLE IF NOT EXISTS ecommerce_lab.sales (
 order_id integer NOT NULL UNIQUE,
 order_item_id integer PRIMARY KEY,
 order_date date NOT NULL CHECK (order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'),
 customer_id integer NOT NULL, age integer NOT NULL CHECK (age BETWEEN 20 AND 70),
 gender text NOT NULL, region text NOT NULL, product_name text NOT NULL, category text NOT NULL,
 quantity integer NOT NULL CHECK (quantity > 0), unit_price integer NOT NULL CHECK (unit_price > 0),
 discount_rate integer NOT NULL CHECK (discount_rate BETWEEN 0 AND 100),
 sales_amount bigint NOT NULL CHECK (sales_amount = quantity::bigint * unit_price * (100-discount_rate)/100),
 cost_amount bigint NOT NULL CHECK (cost_amount >= 0),
 payment_method text NOT NULL, order_status text NOT NULL CHECK (order_status IN ('Completed','Cancelled','Returned')),
 rating integer CHECK (rating BETWEEN 1 AND 5),
 CHECK ((order_status = 'Completed') = (rating IS NOT NULL))
);
-- Import CSV into this empty table using DBeaver. Do not append twice.
SELECT COUNT(*) FROM ecommerce_lab.sales;
