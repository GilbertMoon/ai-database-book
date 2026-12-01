SELECT COUNT(*) AS rows, COUNT(DISTINCT order_item_id) AS unique_items,
 COUNT(*) FILTER (WHERE order_status='Completed') AS completed,
 SUM(sales_amount) FILTER (WHERE order_status='Completed') AS completed_sales,
 SUM(sales_amount-cost_amount) FILTER (WHERE order_status='Completed') AS gross_profit
FROM ecommerce_lab.sales;
-- expected: 10000, 10000, 8748, 2719046800, 594567950
SELECT date_trunc('month',order_date)::date AS month, SUM(sales_amount) AS sales
FROM ecommerce_lab.sales WHERE order_status='Completed' GROUP BY 1 ORDER BY 1;
