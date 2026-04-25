USE foodrun_db;

-- Test 1: invalid order status
INSERT INTO orders (
    order_id, customer_id, restaurant_id, order_date,
    delivery_address, status, notes, total_amount
) VALUES (
    7, 1, 1, '2025-04-04',
    '999 Test Ave, Miami FL', 'shipping', NULL, 12.99
);

-- MySQL error message:
-- ERROR 3819 (HY000): Check constraint 'chk_order_status' is violated.


-- Test 2: negative item price
INSERT INTO menu_items (
    item_id, restaurant_id, item_name, description,
    category, price, is_available
) VALUES (
    19, 1, 'Invalid Item', 'This should fail',
    'Entree', -5.00, TRUE
);

-- MySQL error message:
-- ERROR 3819 (HY000): Check constraint 'chk_menu_price' is violated.


-- Test 3: invalid foreign key
INSERT INTO orders (
    order_id, customer_id, restaurant_id, order_date,
    delivery_address, status, notes, total_amount
) VALUES (
    8, 99, 1, '2025-04-04',
    '404 Missing Customer St', 'pending', NULL, 10.00
);

-- MySQL error message:
-- ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails (`foodrun_db`.`orders`, CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`))
