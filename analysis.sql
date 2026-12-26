USE sales_project;
-- Step 1: remove duplicate rows and add revenue
CREATE OR REPLACE VIEW clean_sales AS
SELECT DISTINCT *, quantity * unit_price * (100 - discount_pct) / 100.0 AS revenue
FROM sales_data;

-- Q1. Total orders and revenue from delivered orders
SELECT COUNT(*) AS orders, ROUND(SUM(revenue)) AS total_revenue
FROM clean_sales WHERE status = 'Delivered';

-- Q2. Monthly revenue trend
SELECT SUBSTR(order_date, 1, 7) AS order_month, ROUND(SUM(revenue)) AS total_revenue
FROM clean_sales WHERE status = 'Delivered'
GROUP BY SUBSTR(order_date, 1, 7) ORDER BY order_month;

-- Q3. Best selling products
SELECT product, SUM(quantity) AS units, ROUND(SUM(revenue)) AS total_revenue
FROM clean_sales WHERE status = 'Delivered'
GROUP BY product ORDER BY total_revenue DESC;

-- Q4. Which channel earns the most?
SELECT channel, COUNT(*) AS orders, ROUND(SUM(revenue)) AS total_revenue
FROM clean_sales WHERE status = 'Delivered'
GROUP BY channel ORDER BY total_revenue DESC;

-- Q5. Return rate by product
SELECT product,
       ROUND(100.0 * SUM(CASE WHEN status = 'Returned' THEN 1 ELSE 0 END) / COUNT(*), 1) AS return_pct
FROM clean_sales GROUP BY product ORDER BY return_pct DESC;
