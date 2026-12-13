USE ShopEasy;

SELECT customer_id, name, password_hash FROM customers WHERE email = 'arun@example.com';

SELECT product_id, name, price, stock_qty FROM products
WHERE category_id = 1 ORDER BY product_id LIMIT 3 OFFSET 0;

CALL place_order(2, 16, 1);

SELECT o.order_id, o.order_date, o.status, p.name, i.quantity, i.unit_price, o.total_amount
FROM orders o JOIN order_items i USING (order_id) JOIN products p USING (product_id)
WHERE o.customer_id = 1 ORDER BY o.order_date DESC;

SELECT name, stock_qty FROM products WHERE stock_qty < 10 ORDER BY stock_qty;
SELECT DATE(order_date) AS sale_date, COUNT(*) AS orders, SUM(total_amount) AS sales
FROM orders WHERE status <> 'Cancelled' GROUP BY DATE(order_date) ORDER BY sale_date DESC;

PREPARE login_stmt FROM
  'SELECT customer_id, name, password_hash FROM customers WHERE email = ?';
SET @email = 'arun@example.com';
EXECUTE login_stmt USING @email;
DEALLOCATE PREPARE login_stmt;

PREPARE list_stmt FROM
  'SELECT product_id, name, price, stock_qty FROM products WHERE category_id = ? ORDER BY product_id LIMIT ? OFFSET ?';
SET @cat = 1, @lim = 3, @off = 0;
EXECUTE list_stmt USING @cat, @lim, @off;
DEALLOCATE PREPARE list_stmt;



