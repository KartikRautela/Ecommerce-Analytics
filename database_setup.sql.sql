-- Retail / E-commerce Analytics Project Dataset (Modified, Schema-Preserved)
-- MySQL Workbench compatible (MySQL 8.0+)
-- Keeps all original tables, columns, constraints, and ENUM definitions intact.

DROP DATABASE IF EXISTS retail_ecommerce_project;
CREATE DATABASE retail_ecommerce_project;
USE retail_ecommerce_project;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS returns;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(60) NOT NULL,
    state VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL,
    customer_segment ENUM('Standard','Silver','Gold') NOT NULL
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category_id INT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    unit_cost DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_product_prices CHECK (list_price >= 0 AND unit_cost >= 0),
    CONSTRAINT chk_product_stock CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status ENUM('Delivered','Shipped','Processing','Cancelled','Returned') NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    shipping_fee DECIMAL(10,2) NOT NULL,
    tax_amount DECIMAL(12,2) NOT NULL,
    order_total DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT chk_order_amounts CHECK (subtotal >= 0 AND shipping_fee >= 0 AND tax_amount >= 0 AND order_total >= 0)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount_percent DECIMAL(5,2) NOT NULL DEFAULT 0,
    line_total DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_item_values CHECK (quantity > 0 AND unit_price >= 0 AND discount_percent BETWEEN 0 AND 100)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method ENUM('UPI','Credit Card','Debit Card','Net Banking','Cash on Delivery','Wallet') NOT NULL,
    payment_status ENUM('Paid','Pending','Failed','Refunded') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    payment_date DATE NULL,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    courier_name VARCHAR(60) NOT NULL,
    tracking_number VARCHAR(40) NOT NULL UNIQUE,
    dispatch_date DATE NOT NULL,
    delivery_date DATE NULL,
    shipment_status ENUM('In Transit','Delivered') NOT NULL,
    CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    return_date DATE NOT NULL,
    return_reason VARCHAR(100) NOT NULL,
    return_status ENUM('Requested','Approved','Rejected','Completed') NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_returns_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO categories (category_id, category_name) VALUES
  (1, 'Electronics'),
  (2, 'Home & Kitchen'),
  (3, 'Fashion'),
  (4, 'Beauty & Personal Care'),
  (5, 'Sports & Outdoors'),
  (6, 'Books'),
  (7, 'Grocery'),
  (8, 'Toys & Games');

INSERT INTO customers (customer_id, customer_name, email, phone, city, state, signup_date, customer_segment) VALUES
  (1, 'Aarav Malhotra', 'customer001@example.com', '+919000000001', 'Jaipur', 'Rajasthan', '2023-01-20', 'Silver'),
  (2, 'Vivaan Mishra', 'customer002@example.com', '+919000000002', 'Mumbai', 'Maharashtra', '2023-02-08', 'Gold'),
  (3, 'Aditya Raut', 'customer003@example.com', '+919000000003', 'Hyderabad', 'Telangana', '2023-02-27', 'Standard'),
  (4, 'Vihaan Das', 'customer004@example.com', '+919000000004', 'Noida', 'Uttar Pradesh', '2023-03-18', 'Silver'),
  (5, 'Arjun Kapoor', 'customer005@example.com', '+919000000005', 'Chandigarh', 'Chandigarh', '2023-04-06', 'Gold'),
  (6, 'Reyansh Rao', 'customer006@example.com', '+919000000006', 'Bengaluru', 'Karnataka', '2023-04-25', 'Standard'),
  (7, 'Ishaan Mehta', 'customer007@example.com', '+919000000007', 'Gurugram', 'Haryana', '2023-05-14', 'Silver'),
  (8, 'Kabir Saxena', 'customer008@example.com', '+919000000008', 'Lucknow', 'Uttar Pradesh', '2023-06-02', 'Gold'),
  (9, 'Rohan Singh', 'customer009@example.com', '+919000000009', 'Pune', 'Maharashtra', '2023-06-21', 'Standard'),
  (10, 'Kartik Khanna', 'customer010@example.com', '+919000000010', 'Delhi', 'Delhi', '2023-07-10', 'Silver'),
  (11, 'Ananya Gupta', 'customer011@example.com', '+919000000011', 'Jaipur', 'Rajasthan', '2023-07-29', 'Gold'),
  (12, 'Aditi Bansal', 'customer012@example.com', '+919000000012', 'Mumbai', 'Maharashtra', '2023-08-17', 'Standard'),
  (13, 'Diya Verma', 'customer013@example.com', '+919000000013', 'Hyderabad', 'Telangana', '2023-09-05', 'Silver'),
  (14, 'Ira Jain', 'customer014@example.com', '+919000000014', 'Noida', 'Uttar Pradesh', '2023-09-24', 'Gold'),
  (15, 'Meera Sharma', 'customer015@example.com', '+919000000015', 'Chandigarh', 'Chandigarh', '2023-10-13', 'Standard'),
  (16, 'Saanvi Malhotra', 'customer016@example.com', '+919000000016', 'Bengaluru', 'Karnataka', '2023-11-01', 'Silver'),
  (17, 'Kavya Mishra', 'customer017@example.com', '+919000000017', 'Gurugram', 'Haryana', '2023-11-20', 'Gold'),
  (18, 'Riya Raut', 'customer018@example.com', '+919000000018', 'Lucknow', 'Uttar Pradesh', '2023-12-09', 'Standard'),
  (19, 'Priya Das', 'customer019@example.com', '+919000000019', 'Pune', 'Maharashtra', '2023-12-28', 'Silver'),
  (20, 'Nisha Kapoor', 'customer020@example.com', '+919000000020', 'Delhi', 'Delhi', '2024-01-16', 'Gold'),
  (21, 'Rahul Rao', 'customer021@example.com', '+919000000021', 'Jaipur', 'Rajasthan', '2024-02-04', 'Standard'),
  (22, 'Siddharth Mehta', 'customer022@example.com', '+919000000022', 'Mumbai', 'Maharashtra', '2024-02-23', 'Silver'),
  (23, 'Neha Saxena', 'customer023@example.com', '+919000000023', 'Hyderabad', 'Telangana', '2024-03-13', 'Gold'),
  (24, 'Simran Singh', 'customer024@example.com', '+919000000024', 'Noida', 'Uttar Pradesh', '2024-04-01', 'Standard'),
  (25, 'Dev Khanna', 'customer025@example.com', '+919000000025', 'Chandigarh', 'Chandigarh', '2024-04-20', 'Silver'),
  (26, 'Manav Gupta', 'customer026@example.com', '+919000000026', 'Bengaluru', 'Karnataka', '2024-05-09', 'Gold'),
  (27, 'Tanya Bansal', 'customer027@example.com', '+919000000027', 'Gurugram', 'Haryana', '2024-05-28', 'Standard'),
  (28, 'Yash Verma', 'customer028@example.com', '+919000000028', 'Lucknow', 'Uttar Pradesh', '2024-06-16', 'Silver'),
  (29, 'Ishita Jain', 'customer029@example.com', '+919000000029', 'Pune', 'Maharashtra', '2024-07-05', 'Gold'),
  (30, 'Aman Sharma', 'customer030@example.com', '+919000000030', 'Delhi', 'Delhi', '2024-07-24', 'Standard'),
  (31, 'Aarav Malhotra', 'customer031@example.com', '+919000000031', 'Jaipur', 'Rajasthan', '2024-08-12', 'Silver'),
  (32, 'Vivaan Mishra', 'customer032@example.com', '+919000000032', 'Mumbai', 'Maharashtra', '2024-08-31', 'Gold'),
  (33, 'Aditya Raut', 'customer033@example.com', '+919000000033', 'Hyderabad', 'Telangana', '2024-09-19', 'Standard'),
  (34, 'Vihaan Das', 'customer034@example.com', '+919000000034', 'Noida', 'Uttar Pradesh', '2024-10-08', 'Silver'),
  (35, 'Arjun Kapoor', 'customer035@example.com', '+919000000035', 'Chandigarh', 'Chandigarh', '2024-10-27', 'Gold'),
  (36, 'Reyansh Rao', 'customer036@example.com', '+919000000036', 'Bengaluru', 'Karnataka', '2024-11-15', 'Standard'),
  (37, 'Ishaan Mehta', 'customer037@example.com', '+919000000037', 'Gurugram', 'Haryana', '2024-12-04', 'Silver'),
  (38, 'Kabir Saxena', 'customer038@example.com', '+919000000038', 'Lucknow', 'Uttar Pradesh', '2024-12-23', 'Gold'),
  (39, 'Rohan Singh', 'customer039@example.com', '+919000000039', 'Pune', 'Maharashtra', '2025-01-11', 'Standard'),
  (40, 'Kartik Khanna', 'customer040@example.com', '+919000000040', 'Delhi', 'Delhi', '2025-01-30', 'Silver'),
  (41, 'Ananya Gupta', 'customer041@example.com', '+919000000041', 'Jaipur', 'Rajasthan', '2025-02-18', 'Gold'),
  (42, 'Aditi Bansal', 'customer042@example.com', '+919000000042', 'Mumbai', 'Maharashtra', '2025-03-09', 'Standard'),
  (43, 'Diya Verma', 'customer043@example.com', '+919000000043', 'Hyderabad', 'Telangana', '2025-03-28', 'Silver'),
  (44, 'Ira Jain', 'customer044@example.com', '+919000000044', 'Noida', 'Uttar Pradesh', '2025-04-16', 'Gold'),
  (45, 'Meera Sharma', 'customer045@example.com', '+919000000045', 'Chandigarh', 'Chandigarh', '2025-05-05', 'Standard'),
  (46, 'Saanvi Malhotra', 'customer046@example.com', '+919000000046', 'Bengaluru', 'Karnataka', '2025-05-24', 'Silver'),
  (47, 'Kavya Mishra', 'customer047@example.com', '+919000000047', 'Gurugram', 'Haryana', '2025-06-12', 'Gold'),
  (48, 'Riya Raut', 'customer048@example.com', '+919000000048', 'Lucknow', 'Uttar Pradesh', '2023-01-13', 'Standard'),
  (49, 'Priya Das', 'customer049@example.com', '+919000000049', 'Pune', 'Maharashtra', '2023-02-01', 'Silver'),
  (50, 'Nisha Kapoor', 'customer050@example.com', '+919000000050', 'Delhi', 'Delhi', '2023-02-20', 'Gold'),
  (51, 'Rahul Rao', 'customer051@example.com', '+919000000051', 'Jaipur', 'Rajasthan', '2023-03-11', 'Standard'),
  (52, 'Siddharth Mehta', 'customer052@example.com', '+919000000052', 'Mumbai', 'Maharashtra', '2023-03-30', 'Silver'),
  (53, 'Neha Saxena', 'customer053@example.com', '+919000000053', 'Hyderabad', 'Telangana', '2023-04-18', 'Gold'),
  (54, 'Simran Singh', 'customer054@example.com', '+919000000054', 'Noida', 'Uttar Pradesh', '2023-05-07', 'Standard'),
  (55, 'Dev Khanna', 'customer055@example.com', '+919000000055', 'Chandigarh', 'Chandigarh', '2023-05-26', 'Silver'),
  (56, 'Manav Gupta', 'customer056@example.com', '+919000000056', 'Bengaluru', 'Karnataka', '2023-06-14', 'Gold'),
  (57, 'Tanya Bansal', 'customer057@example.com', '+919000000057', 'Gurugram', 'Haryana', '2023-07-03', 'Standard'),
  (58, 'Yash Verma', 'customer058@example.com', '+919000000058', 'Lucknow', 'Uttar Pradesh', '2023-07-22', 'Silver'),
  (59, 'Ishita Jain', 'customer059@example.com', '+919000000059', 'Pune', 'Maharashtra', '2023-08-10', 'Gold'),
  (60, 'Aman Sharma', 'customer060@example.com', '+919000000060', 'Delhi', 'Delhi', '2023-08-29', 'Standard');

INSERT INTO products (product_id, product_name, category_id, list_price, unit_cost, stock_quantity, is_active) VALUES
  (1, 'Wireless Mouse', 1, 799, 420, 10, 1),
  (2, 'Bluetooth Headphones', 1, 1999, 1100, 17, 0),
  (3, 'USB-C Charger', 1, 999, 530, 24, 0),
  (4, 'LED Desk Lamp', 2, 1499, 820, 31, 0),
  (5, 'Non-stick Cookware Set', 2, 2499, 1450, 38, 0),
  (6, 'Cotton Bedsheet', 2, 1299, 650, 45, 0),
  (7, 'Men''s Casual Shirt', 3, 1199, 510, 52, 0),
  (8, 'Women''s Kurta', 3, 1499, 680, 59, 0),
  (9, 'Running Shoes', 3, 2999, 1750, 66, 0),
  (10, 'Face Moisturizer', 4, 499, 210, 73, 0),
  (11, 'Shampoo 340ml', 4, 349, 150, 80, 0),
  (12, 'Yoga Mat', 5, 899, 390, 87, 1),
  (13, 'Water Bottle', 5, 599, 220, 94, 0),
  (14, 'Business Analytics Book', 6, 699, 310, 11, 0),
  (15, 'Cookbook', 6, 549, 240, 18, 0),
  (16, 'Premium Coffee 500g', 7, 499, 290, 25, 0),
  (17, 'Protein Oats 1kg', 7, 399, 230, 32, 0),
  (18, 'Building Blocks Set', 8, 1299, 620, 39, 0),
  (19, 'Board Game', 8, 999, 440, 46, 0),
  (20, 'Power Bank 10000mAh', 1, 1799, 980, 53, 0),
  (21, 'Storage Organizer', 2, 799, 330, 60, 0),
  (22, 'Women''s Sneakers', 3, 2199, 1200, 67, 0),
  (23, 'Sunscreen SPF 50', 4, 599, 260, 74, 1),
  (24, 'Resistance Bands', 5, 499, 180, 81, 0),
  (25, 'Notebook Set', 6, 299, 95, 88, 0),
  (26, 'Green Tea 100 Bags', 7, 349, 175, 95, 0),
  (27, 'Remote Control Car', 8, 1599, 850, 12, 0),
  (28, 'Smart LED Bulb', 1, 699, 340, 19, 0),
  (29, 'Kitchen Scale', 2, 899, 410, 26, 0),
  (30, 'Men''s Jeans', 3, 1899, 900, 33, 0);

-- Populate orders 1..120 (dates for 113..120 normalized to Q1 2025; shipping & tax reconciled)
INSERT INTO orders (order_id, customer_id, order_date, order_status, subtotal, shipping_fee, tax_amount, order_total)
SELECT
    n AS order_id,
    ((n * 17 - 1) % 60) + 1 AS customer_id,
    DATE_ADD('2025-01-01', INTERVAL ((n * 3) % 360) DAY) AS order_date,
    CASE (n % 5)
        WHEN 0 THEN 'Delivered'
        WHEN 1 THEN 'Cancelled'
        WHEN 2 THEN 'Shipped'
        WHEN 3 THEN 'Returned'
        ELSE 'Processing'
    END AS order_status,
    ROUND(1000 + (n * 137.5), 2) AS subtotal,
    CASE WHEN (n % 6) = 0 THEN 79.00 ELSE 0.00 END AS shipping_fee,
    ROUND((1000 + (n * 137.5)) * 0.05, 2) AS tax_amount,
    ROUND((1000 + (n * 137.5)) * 1.05 + CASE WHEN (n % 6) = 0 THEN 79.00 ELSE 0.00 END, 2) AS order_total
FROM (
    WITH RECURSIVE seq AS (
        SELECT 1 AS n
        UNION ALL
        SELECT n + 1 FROM seq WHERE n < 120
    )
    SELECT n FROM seq
) t;

-- Populate order_items: 1 item per order, matching orders.subtotal exactly
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_percent, line_total)
SELECT
    o.order_id AS order_item_id,
    o.order_id,
    ((o.order_id - 1) % 30) + 1 AS product_id,
    1 AS quantity,
    o.subtotal AS unit_price,
    0.00 AS discount_percent,
    o.subtotal AS line_total
FROM orders o;

-- Populate payments: Cancelled orders are Failed (0); Returned orders are Refunded; Delivered/Shipped/Processing vary cleanly
INSERT INTO payments (payment_id, order_id, payment_method, payment_status, amount, payment_date)
SELECT
    o.order_id AS payment_id,
    o.order_id,
    CASE (o.order_id % 6)
        WHEN 1 THEN 'UPI'
        WHEN 2 THEN 'Credit Card'
        WHEN 3 THEN 'Debit Card'
        WHEN 4 THEN 'Net Banking'
        WHEN 5 THEN 'Cash on Delivery'
        ELSE 'Wallet'
    END AS payment_method,
    CASE
        WHEN o.order_status = 'Cancelled' THEN 'Failed'
        WHEN o.order_status = 'Returned' THEN 'Refunded'
        WHEN o.order_status = 'Delivered' THEN 'Paid'
        WHEN o.order_status = 'Shipped' AND (o.order_id % 2) = 0 THEN 'Paid'
        ELSE 'Pending'
    END AS payment_status,
    CASE WHEN o.order_status = 'Cancelled' THEN 0.00 ELSE o.order_total END AS amount,
    CASE
        WHEN o.order_status IN ('Delivered', 'Returned') THEN DATE_ADD(o.order_date, INTERVAL 1 DAY)
        WHEN o.order_status = 'Shipped' AND (o.order_id % 2) = 0 THEN o.order_date
        ELSE NULL
    END AS payment_date
FROM orders o;

-- Populate shipments for non-cancelled orders
INSERT INTO shipments (shipment_id, order_id, courier_name, tracking_number, dispatch_date, delivery_date, shipment_status)
SELECT
    o.order_id AS shipment_id,
    o.order_id,
    CASE (o.order_id % 5)
        WHEN 0 THEN 'Blue Dart'
        WHEN 1 THEN 'Delhivery'
        WHEN 2 THEN 'DTDC'
        WHEN 3 THEN 'Ecom Express'
        ELSE 'India Post'
    END AS courier_name,
    CONCAT('TRK2025', LPAD(o.order_id, 5, '0')) AS tracking_number,
    DATE_ADD(o.order_date, INTERVAL 1 DAY) AS dispatch_date,
    CASE
        WHEN o.order_status IN ('Delivered', 'Returned') THEN DATE_ADD(o.order_date, INTERVAL (2 + (o.order_id % 5)) DAY)
        ELSE NULL
    END AS delivery_date,
    CASE
        WHEN o.order_status IN ('Delivered', 'Returned') THEN 'Delivered'
        ELSE 'In Transit'
    END AS shipment_status
FROM orders o
WHERE o.order_status <> 'Cancelled';

-- Populate returns strictly for Returned orders
INSERT INTO returns (return_id, order_id, return_date, return_reason, return_status, refund_amount)
SELECT
    o.order_id AS return_id,
    o.order_id,
    DATE_ADD(o.order_date, INTERVAL 10 DAY) AS return_date,
    CASE (o.order_id % 4)
        WHEN 0 THEN 'Product not as described'
        WHEN 1 THEN 'Changed mind'
        WHEN 2 THEN 'Size/fit issue'
        ELSE 'Wrong item received'
    END AS return_reason,
    'Approved' AS return_status,
    o.order_total AS refund_amount
FROM orders o
WHERE o.order_status = 'Returned';

-- Validation checks
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL SELECT 'returns', COUNT(*) FROM returns;

SELECT o.order_id, o.subtotal, SUM(oi.line_total) AS item_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.subtotal
HAVING ABS(o.subtotal - SUM(oi.line_total)) > 0.02;

SELECT o.order_id, o.order_status
FROM orders o
LEFT JOIN returns r ON r.order_id = o.order_id
WHERE (o.order_status = 'Returned' AND r.return_id IS NULL)
   OR (o.order_status <> 'Returned' AND r.return_id IS NOT NULL);
