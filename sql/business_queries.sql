-- Total Revenue
SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;

-- Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Top Payment Methods
SELECT payment_type,
       COUNT(*) AS total_transactions
FROM payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- Top Customer States
SELECT customer_state,
       COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;

-- Order Status Analysis
SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Highest Revenue States
SELECT c.customer_state,
       ROUND(SUM(p.payment_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 10;