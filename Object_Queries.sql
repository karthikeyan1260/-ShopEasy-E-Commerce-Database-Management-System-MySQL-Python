USE ShopEasy;

CREATE OR REPLACE VIEW order_summary AS
SELECT o.order_id, c.name AS customer_name, COALESCE(SUM(i.quantity),0) AS items_count,
       o.total_amount, o.status
FROM orders o JOIN customers c USING (customer_id)
LEFT JOIN order_items i USING (order_id)
GROUP BY o.order_id, c.name, o.total_amount, o.status;

EXPLAIN SELECT * FROM products IGNORE INDEX (idx_products_name) WHERE name = 'Yoga Mat';
EXPLAIN SELECT * FROM products WHERE name = 'Yoga Mat';
EXPLAIN SELECT * FROM orders IGNORE INDEX (idx_orders_customer) WHERE customer_id = 1;
EXPLAIN SELECT * FROM orders WHERE customer_id = 1;

DELIMITER $$
CREATE TRIGGER trg_reduce_stock AFTER INSERT ON order_items FOR EACH ROW
BEGIN
  UPDATE products SET stock_qty = stock_qty - NEW.quantity WHERE product_id = NEW.product_id;
END$$

CREATE TRIGGER trg_price_log AFTER UPDATE ON products FOR EACH ROW
BEGIN
  IF NEW.price <> OLD.price THEN
    INSERT INTO price_history (product_id, old_price, new_price)
    VALUES (OLD.product_id, OLD.price, NEW.price);
  END IF;
END$$

CREATE PROCEDURE place_order(IN p_customer_id INT, IN p_product_id INT, IN p_qty INT)
BEGIN
  DECLARE v_stock INT DEFAULT NULL;
  DECLARE v_price DECIMAL(10,2);
  DECLARE v_order INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;

  IF p_qty IS NULL OR p_qty <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be positive';
  END IF;
  START TRANSACTION;
  SELECT stock_qty, ROUND(price * (1 - discount_percent / 100), 2) INTO v_stock, v_price
  FROM products WHERE product_id = p_product_id FOR UPDATE;
  IF v_stock IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found';
  END IF;
  IF v_stock < p_qty THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock';
  END IF;
  INSERT INTO orders (customer_id, total_amount) VALUES (p_customer_id, v_price * p_qty);
  SET v_order = LAST_INSERT_ID();
  INSERT INTO order_items (order_id, product_id, quantity, unit_price)
  VALUES (v_order, p_product_id, p_qty, v_price);
  COMMIT;
  SELECT v_order AS order_id;
END$$

CREATE FUNCTION get_customer_total(p_customer_id INT) RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
  RETURN (SELECT COALESCE(SUM(total_amount),0) FROM orders
          WHERE customer_id = p_customer_id AND status <> 'Cancelled');
END$$

CREATE PROCEDURE checkout_with_payment(IN p_customer_id INT, IN p_product_id INT,
  IN p_qty INT, IN p_method VARCHAR(20), IN p_payment_ok BOOLEAN)
BEGIN
  DECLARE v_order INT;
  DECLARE v_price DECIMAL(10,2) DEFAULT NULL;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  INSERT INTO orders (customer_id) VALUES (p_customer_id);
  SET v_order = LAST_INSERT_ID();
  SELECT ROUND(price * (1 - discount_percent / 100), 2) INTO v_price
  FROM products WHERE product_id = p_product_id FOR UPDATE;
  IF v_price IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found';
  END IF;
  INSERT INTO order_items (order_id, product_id, quantity, unit_price)
  VALUES (v_order, p_product_id, p_qty, v_price);
  UPDATE orders SET total_amount =
    (SELECT SUM(quantity * unit_price) FROM order_items WHERE order_id = v_order)
  WHERE order_id = v_order;
  IF p_payment_ok THEN
    INSERT INTO payments (order_id, payment_method, payment_status, paid_at)
    VALUES (v_order, p_method, 'Success', NOW());
    COMMIT;
    SELECT 'COMMITTED' AS result;
  ELSE
    ROLLBACK;
    SELECT 'ROLLED BACK' AS result;
  END IF;
END$$
DELIMITER ;

SHOW TRIGGERS;
SHOW PROCEDURE STATUS WHERE Db = 'shopeasy';
SHOW FUNCTION STATUS WHERE Db = 'shopeasy';

DROP TRIGGER IF EXISTS trg_reduce_stock;
DROP TRIGGER IF EXISTS trg_price_log;
DROP PROCEDURE IF EXISTS place_order;
DROP FUNCTION IF EXISTS get_customer_total;
DROP PROCEDURE IF EXISTS checkout_with_payment;



