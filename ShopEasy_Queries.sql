USE ShopEasy;

SELECT name, price FROM products WHERE price BETWEEN 500 AND 5000 ORDER BY price DESC;

SELECT customer_id, name, email FROM customers WHERE city = 'Chennai';

SELECT name, price FROM products ORDER BY price DESC LIMIT 5;

SELECT name, stock_qty FROM products WHERE stock_qty < 10;

SELECT name, price FROM products WHERE name LIKE '%phone%';

SELECT (SELECT COUNT(*) FROM customers) AS total_customers,
       (SELECT COUNT(*) FROM products) AS total_products;
       
SELECT o.order_id, c.name, o.order_date, o.total_amount
FROM orders o INNER JOIN customers c ON c.customer_id = o.customer_id;

SELECT c.name, o.order_id, o.total_amount
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;

SELECT p.name, c.category_name FROM products p JOIN categories c USING (category_id);

SELECT c.category_name, COALESCE(SUM(CASE WHEN o.status <> 'Cancelled' THEN i.quantity * i.unit_price END), 0) AS total_sales
FROM categories c
LEFT JOIN products p USING (category_id)
LEFT JOIN order_items i USING (product_id)
LEFT JOIN orders o USING (order_id)
GROUP BY c.category_id, c.category_name ORDER BY total_sales DESC;

SELECT c.name, COUNT(*) AS order_count
FROM customers c JOIN orders o USING (customer_id)
GROUP BY c.customer_id, c.name HAVING COUNT(*) > 2;

SELECT MONTH(order_date) AS month_no, SUM(total_amount) AS revenue
FROM orders WHERE YEAR(order_date) = YEAR(CURDATE()) AND status <> 'Cancelled'
GROUP BY MONTH(order_date) ORDER BY month_no;

SELECT p.name, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(r.review_id) AS reviews
FROM products p LEFT JOIN reviews r USING (product_id)
GROUP BY p.product_id, p.name ORDER BY avg_rating DESC;

SELECT p.name, SUM(i.quantity) AS units_sold
FROM order_items i JOIN orders o USING (order_id) JOIN products p USING (product_id)
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.name ORDER BY units_sold DESC, p.name LIMIT 3;

SELECT name FROM products p
WHERE NOT EXISTS (SELECT 1 FROM order_items i WHERE i.product_id = p.product_id);

SELECT c.name, SUM(o.total_amount) AS spent
FROM customers c JOIN orders o USING (customer_id)
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) > (SELECT AVG(total_amount) FROM orders WHERE status <> 'Cancelled');

SELECT name, price FROM products
WHERE price = (SELECT MAX(price) FROM products WHERE price < (SELECT MAX(price) FROM products));

WITH coverage AS (
  SELECT o.customer_id, COUNT(DISTINCT p.category_id) AS cats
  FROM orders o JOIN order_items i USING (order_id) JOIN products p USING (product_id)
  WHERE o.status <> 'Cancelled' GROUP BY o.customer_id)
SELECT c.name, v.cats FROM coverage v JOIN customers c USING (customer_id)
WHERE v.cats = (SELECT MAX(cats) FROM coverage);

