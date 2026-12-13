USE ShopEasy;

INSERT INTO categories (category_name) VALUES ('Electronics'), ('Fashion'), ('Home & Kitchen'), ('Books'), ('Sports');

INSERT INTO products (name, description, price, stock_qty, category_id) VALUES
('Smartphone X5', 'Smartphone X5 from ShopEasy', 15999, 25, 1),
('Wireless Headphones', 'Wireless Headphones from ShopEasy', 2499, 40, 1),
('Laptop Pro 14', 'Laptop Pro 14 from ShopEasy', 62999, 8, 1),
('Bluetooth Speaker', 'Bluetooth Speaker from ShopEasy', 1799, 30, 1),
('Phone Charger 33W', 'Phone Charger 33W from ShopEasy', 699, 6, 1),
('Cotton T-Shirt', 'Cotton T-Shirt from ShopEasy', 499, 100, 2),
('Denim Jeans', 'Denim Jeans from ShopEasy', 1499, 60, 2),
('Running Shoes', 'Running Shoes from ShopEasy', 2999, 35, 2),
('Leather Wallet', 'Leather Wallet from ShopEasy', 899, 5, 2),
('Mixer Grinder', 'Mixer Grinder from ShopEasy', 3499, 20, 3),
('Non-stick Pan', 'Non-stick Pan from ShopEasy', 999, 45, 3),
('Electric Kettle', 'Electric Kettle from ShopEasy', 1299, 9, 3),
('Air Fryer', 'Air Fryer from ShopEasy', 5499, 12, 3),
('Python Crash Course', 'Python Crash Course from ShopEasy', 650, 50, 4),
('SQL Fundamentals', 'SQL Fundamentals from ShopEasy', 450, 40, 4),
('Atomic Habits', 'Atomic Habits from ShopEasy', 550, 70, 4),
('Cricket Bat', 'Cricket Bat from ShopEasy', 2199, 18, 5),
('Yoga Mat', 'Yoga Mat from ShopEasy', 799, 55, 5),
('Football', 'Football from ShopEasy', 999, 4, 5),
('Dumbbell Set 10kg', 'Dumbbell Set 10kg from ShopEasy', 1899, 15, 5);

INSERT INTO customers (name, email, phone, password_hash, city) VALUES
('Arun Kumar', 'arun@example.com', '9000000001', 'demo_hash_1', 'Chennai'),
('Priya Sharma', 'priya@example.com', '9000000002', 'demo_hash_2', 'Bengaluru'),
('Rahul Verma', 'rahul@example.com', '9000000003', 'demo_hash_3', 'Mumbai'),
('Divya Raman', 'divya@example.com', '9000000004', 'demo_hash_4', 'Chennai'),
('Sanjay Iyer', 'sanjay@example.com', '9000000005', 'demo_hash_5', 'Coimbatore'),
('Meena Lakshmi', 'meena@example.com', '9000000006', 'demo_hash_6', 'Chennai'),
('Vikram Singh', 'vikram@example.com', '9000000007', 'demo_hash_7', 'Delhi'),
('Anitha Joseph', 'anitha@example.com', '9000000008', 'demo_hash_8', 'Kochi'),
('Karan Mehta', 'karan@example.com', '9000000009', 'demo_hash_9', 'Pune'),
('Sneha Reddy', 'sneha@example.com', '9000000010', 'demo_hash_10', 'Hyderabad'),
('Farhan Ali', 'farhan@example.com', '9000000011', 'demo_hash_11', 'Madurai');

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1, 1, '2026-01-10 10:30:00', 'Delivered'),
(2, 1, '2026-02-14 10:30:00', 'Delivered'),
(3, 1, '2026-03-20 10:30:00', 'Delivered'),
(4, 2, '2026-02-02 10:30:00', 'Delivered'),
(5, 2, '2026-04-18 10:30:00', 'Delivered'),
(6, 2, '2026-09-05 10:30:00', 'Shipped'),
(7, 3, '2026-03-03 10:30:00', 'Delivered'),
(8, 3, '2026-07-21 10:30:00', 'Cancelled'),
(9, 4, '2026-05-09 10:30:00', 'Delivered'),
(10, 5, '2026-06-15 10:30:00', 'Delivered'),
(11, 6, '2026-08-01 10:30:00', 'Delivered'),
(12, 7, '2026-10-11 10:30:00', 'Shipped'),
(13, 8, '2026-11-04 10:30:00', 'Delivered'),
(14, 9, '2026-11-28 10:30:00', 'Pending'),
(15, 1, '2026-12-05 10:30:00', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 15999),
(1, 6, 2, 499),
(2, 10, 1, 3499),
(2, 14, 1, 650),
(3, 17, 1, 2199),
(3, 2, 1, 2499),
(4, 3, 1, 62999),
(5, 7, 2, 1499),
(5, 16, 1, 550),
(6, 2, 1, 2499),
(7, 13, 1, 5499),
(7, 11, 2, 999),
(8, 8, 1, 2999),
(9, 15, 2, 450),
(9, 14, 1, 650),
(10, 1, 1, 15999),
(10, 5, 2, 699),
(11, 18, 2, 799),
(11, 6, 3, 499),
(12, 4, 2, 1799),
(13, 12, 1, 1299),
(13, 16, 2, 550),
(14, 20, 1, 1899),
(14, 6, 1, 499),
(15, 5, 1, 699),
(15, 18, 1, 799);

SET SQL_SAFE_UPDATES = 0;
UPDATE orders o SET total_amount = (SELECT SUM(quantity * unit_price) FROM order_items i WHERE i.order_id = o.order_id);

INSERT INTO payments (order_id, payment_method, payment_status, paid_at)
SELECT order_id, ELT(1 + order_id % 3, 'UPI','Card','NetBanking'),
       CASE status WHEN 'Cancelled' THEN 'Refunded' WHEN 'Pending' THEN 'Pending' ELSE 'Success' END,
       IF(status = 'Pending', NULL, order_date)
FROM orders;

INSERT INTO reviews (product_id, customer_id, rating, comment) VALUES
(1,1,5,'Great phone'), (1,5,4,'Good value'), (3,2,5,'Very fast'), (6,6,3,'Average fabric'),
(14,4,5,'Clear explanations'), (13,3,4,'Works well'), (2,1,4,'Nice sound'), (16,8,5,'Loved it');

UPDATE products SET price = ROUND(price * 1.10, 2)
WHERE category_id = (SELECT category_id FROM categories WHERE category_name = 'Electronics');

DELETE FROM customers WHERE customer_id = 11;

ALTER TABLE products ADD COLUMN discount_percent DECIMAL(5,2) NOT NULL DEFAULT 0
  CHECK (discount_percent BETWEEN 0 AND 100);


