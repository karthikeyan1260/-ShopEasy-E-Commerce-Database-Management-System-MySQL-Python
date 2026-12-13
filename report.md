# ShopEasy Database: Short Report

![ER diagram](er_diagram.png)

## Relationships
- One-to-many: category → products, customer → orders, order → order_items, order → payments, product → reviews, customer → reviews, product → price_history.
- Many-to-many: orders ↔ products (through `order_items`), customers ↔ products (through `reviews`).

## Why order_items is needed
One order can hold many products and one product can appear in many orders. Storing products inside `orders` would need repeating columns or comma-separated lists, which breaks 1NF, prevents foreign keys and makes totals hard to query. `order_items` also keeps `unit_price` at the time of purchase, so later price changes do not alter old bills.

## Deleting customers (Q7)
A customer with no orders can be deleted. A customer with orders cannot: `ON DELETE RESTRICT` raises error 1451 to protect sales history. That customer's reviews would cascade only if the delete were allowed.

## Design decisions
- Stock is reduced only by the trigger. Also reducing it in `place_order` would deduct it twice.
- `place_order` locks the product row (`FOR UPDATE`) so two buyers cannot take the same last item.
- Cancelled orders are excluded from sales figures. Cancelling does not restock automatically.

## Indexes and EXPLAIN (Q28)
Without the index, EXPLAIN shows a full scan (`type = ALL`); with it, the plan can use `ref`. On tiny tables the optimizer may still choose a scan. `LIKE '%phone%'` cannot use a B-tree index because of the leading wildcard. MySQL already indexes foreign keys, so `orders(customer_id)` adds little beyond naming that index.

## Password storage (Q35)
Plain-text passwords are exposed to anyone who reads the database or a backup, and people reuse passwords. Store a slow, salted hash (bcrypt or argon2) and verify it in Python. Plain SHA-256 is too fast to be safe.

## SQL injection (Q42)
With `%s` placeholders and a separate values tuple, the driver escapes each value so it is treated as data, not SQL. Input like `' OR '1'='1` just fails to match. Never build queries with f-strings or `+`.

## Backup and restore (Q36)
    mysqldump -u root -p --routines --triggers --databases shopeasy > shopeasy_backup.sql
    mysql -u root -p < shopeasy_backup.sql

## How to run
    mysql -u root -p < schema.sql
    mysql -u root -p < data.sql
    mysql -u root -p < queries.sql
    mysql -u root -p < objects.sql
    mysql -u root -p < security.sql
    mysql -u root -p < python_queries.sql

Test transactions (Q33): `CALL checkout_with_payment(4, 2, 1, 'UPI', FALSE);` leaves stock unchanged; `TRUE` commits.
