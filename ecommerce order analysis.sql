-- REVENUE ANALYSIS
-- TOTAL REVENUE
SELECT SUM(price) AS total_revenue
FROM order_items;
-- TOTAL ORDERS
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
-- AVERAGE ORDER VALUE
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT order_id, SUM(price) AS order_total
    FROM order_items
    GROUP BY order_id
) t;
-- CUSTOMER ANALYSIS
-- TOP CUSTOMERS
SELECT o.customer_id,
       SUM(oi.price) AS total_spent
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 10;
-- CUSTOMER DISTRIBUTION
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;
-- PRODUCT ANALYSIS 
-- TOP SELLING PRODUCTS
SELECT product_id,
       SUM(price) AS revenue
FROM order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;
-- PRODUCT DEMAND
SELECT product_id,
       COUNT(*) AS total_orders
FROM order_items
GROUP BY product_id
ORDER BY total_orders DESC;
-- TIME BASED ANALYSIS 
-- DAILY SALES TREND
SELECT DATE(order_purchase_timestamp) AS date,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY date
ORDER BY date;
-- MONTHLY SALES TREND
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;
-- LOCATION ANALYSIS
-- REVENUE BY STATE
SELECT c.customer_state,
       SUM(oi.price) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;
-- PAYMENT ANALYSIS
-- PAYMENT METHOD USAGE
SELECT payment_type,
       COUNT(*) AS usage_count
FROM payments
GROUP BY payment_type
ORDER BY usage_count DESC;
-- REVENUE BY PAYMENT TYPE
SELECT payment_type,
       SUM(payment_value) AS total_revenue
FROM payments
GROUP BY payment_type;
-- CUSTOMER RANKING
SELECT customer_id,
       total_spent,
       RANK() OVER (ORDER BY total_spent DESC) AS rank_num
FROM (
    SELECT o.customer_id,
           SUM(oi.price) AS total_spent
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
) t;
-- RUNNING REVENUE
SELECT order_date,
       SUM(daily_revenue) OVER (ORDER BY order_date) AS cumulative_revenue
FROM (
    SELECT DATE(o.order_purchase_timestamp) AS order_date,
           SUM(oi.price) AS daily_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY order_date
) t;










