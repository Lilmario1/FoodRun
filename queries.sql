-- Show restaurants that are currently open(for Browse page)
SELECT restaurant_name, cuisine, rating, address
FROM restaurants
WHERE is_open = TRUE
ORDER BY rating DESC;

-- Get the menu for one restaurant
SELECT item_name, description, price, category
FROM menu_items
WHERE restaurant_id = 2 AND is_available = TRUE;

-- Filter menu_items by price(under $10)
SELECT item_name, price, category
FROM menu_items
WHERE price < 10.00
ORDER BY price ASC;

-- Show a customer's past orders with restaurant name
SELECT o.order_id, r.restaurant_name, o.order_date, o.total_amount, o.status
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.customer_id = 1
ORDER BY o.order_date DESC;

-- See what items were in a specific order
SELECT i.item_name, oi.quantity, oi.unit_price, oi.line_total
FROM order_items oi
JOIN menu_items i ON oi.item_id = i.item_id
WHERE oi.order_id = 1;

-- Count how many orders each restaurant has
SELECT r.restaurant_name, COUNT(o.order_id) AS total_orders
FROM restaurants r
LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r. restaurant_name;

-- Update customer's information
UPDATE customers
SET phone = '305-123-4567', 
	default_address = '12345 SW 9th St, Miami, FL'
WHERE customer_id = 4;

-- User cancels an order while it is still pending
UPDATE orders
SET status = 'cancelled'
WHERE order_id = 5 AND status = 'pending';

