
-- Q1
SELECT * FROM Products
WHERE is_active = 1 AND list_price <=1000
ORDER BY stock_quantity 



-- Q2
SELECT DISTINCT city, state
FROM customers
WHERE customer_segment = 'Gold'
ORDER BY state ASC, city ASC;



-- Q3
SELECT 
order_id,
customer_id,
order_date,
order_status,
order_total
FROM orders
WHERE order_total >= 8000
ORDER BY order_total DESC
LIMIT 10 
