USE ShopEasy;

CREATE USER IF NOT EXISTS 'shop_admin'@'localhost' IDENTIFIED BY 'ChangeMe_Admin#1';
GRANT ALL PRIVILEGES ON shopeasy.* TO 'shop_admin'@'localhost';

CREATE USER IF NOT EXISTS 'shop_app'@'localhost' IDENTIFIED BY 'ChangeMe_App#1';
GRANT SELECT, INSERT, UPDATE ON shopeasy.customers TO 'shop_app'@'localhost';
GRANT SELECT, INSERT, UPDATE ON shopeasy.orders TO 'shop_app'@'localhost';
GRANT SELECT, INSERT, UPDATE ON shopeasy.order_items TO 'shop_app'@'localhost';
GRANT SELECT, INSERT, UPDATE ON shopeasy.payments TO 'shop_app'@'localhost';
GRANT SELECT, INSERT, UPDATE ON shopeasy.reviews TO 'shop_app'@'localhost';
GRANT SELECT, UPDATE ON shopeasy.products TO 'shop_app'@'localhost';
GRANT SELECT ON shopeasy.categories TO 'shop_app'@'localhost';
GRANT EXECUTE ON PROCEDURE shopeasy.place_order TO 'shop_app'@'localhost';
GRANT EXECUTE ON PROCEDURE shopeasy.checkout_with_payment TO 'shop_app'@'localhost';

