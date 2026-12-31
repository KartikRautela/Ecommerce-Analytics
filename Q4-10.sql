-- Q4
SELECT
list_price - unit_cost AS gross_unit_margin,
stock_quantity,
CASE
   WHEN stock_quantity <=15 THEN 'CRITICAL'
   WHEN stock_quantity <=40 THEN 'LOW'
   ELSE 'HEALTHY'
END AS stock_status
FROM products
ORDER BY stock_quantity ASC









-- Q5
SELECT 
customer_id,
customer_name,
customer_segment,
CONCAT('XXXXXXXXX',RIGHT(phone,4)) AS masked_phone_number
FROM customers









-- Q6
SELECT 
MONTHNAME(order_date) AS month_name,
SUM(subtotal) AS total_subtotal,
SUM(shipping_fee) AS total_shipping_fees,
SUM(tax_amount) AS total_tax_amount,
SUM(order_total) AS total_order_total
FROM orders
GROUP BY MONTHNAME(order_date) 








-- Q7 
SELECT 
COUNT(order_id),
SUM(amount),
AVG(amount),
MIN(payment_date),
MAX(payment_date) 
FROM PAYMENTS



DESC CUSTOMERS

-- Q8
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.customer_segment,
    o.order_total
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;






-- Q9
SELECT 
p.product_name,
c.category_name,
p.list_price
FROM products p
INNER JOIN categories c
     ON p.category_id = c.category_id
WHERE p.is_active = 1



-- Q10
SELECT
o.order_id,
o.order_date,
o.order_total,
p.payment_method,
p.payment_status
FROM orders o
LEFT JOIN payments p
	ON p.order_id = o.order_id
ORDER BY  o.order_date DESC  
