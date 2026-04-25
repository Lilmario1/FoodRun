USE foodrun_db;

INSERT INTO customers (customer_id, full_name, email, phone, default_address) VALUES
(1, 'Piero Espinoza', 'piero1@foodrun.com', '305-555-1001', '120 NW 5th Ave, Miami FL'),
(2, 'Ana Lopez', 'ana2@foodrun.com', '305-555-1002', '88 Coral Way, Coral Gables FL'),
(3, 'David Kim', 'david3@foodrun.com', NULL, '300 College Rd, Miami FL'),
(4, 'Maria Torres', 'maria4@foodrun.com', '305-555-1004', '44 Ocean Dr, Miami Beach FL'),
(5, 'Luis Herrera', 'luis5@foodrun.com', '305-555-1005', '11200 SW 8th St, Miami FL');

INSERT INTO restaurants (restaurant_id, restaurant_name, cuisine, address, rating, is_open) VALUES
(1, 'Mango Grove Kitchen', 'Caribbean', '2200 Biscayne Blvd', 4.7, TRUE),
(2, 'Pasta Palazzo', 'Italian', '1050 Lincoln Rd', 4.2, TRUE),
(3, 'Seoul Bowl', 'Korean', '8900 Flagler St', 4.5, TRUE),
(4, 'Burger Barn', 'American', '3300 NW 27th Ave', 3.8, TRUE),
(5, 'Spice Route', 'Indian', '6700 Bird Rd', 0.0, FALSE);

INSERT INTO menu_items (item_id, restaurant_id, item_name, description, category, price, is_available) VALUES
(1, 1, 'Jerk Chicken Plate', 'Slow-grilled with rice and peas', 'Entree', 12.99, TRUE),
(2, 1, 'Oxtail Stew', 'Braised with butter beans', 'Entree', 16.50, TRUE),
(3, 1, 'Plantain Chips', 'Fried thin and salted', 'Side', 4.00, TRUE),
(4, 1, 'Sorrel Juice', 'Hibiscus and spice blend', 'Drink', 3.00, TRUE),

(5, 2, 'Spaghetti Carbonara', 'Eggs, pecorino, guanciale', 'Entree', 13.50, TRUE),
(6, 2, 'Margherita Pizza', '12-inch, fresh mozzarella, basil', 'Entree', 14.00, TRUE),
(7, 2, 'Tiramisu', 'Classic Italian dessert', 'Dessert', 6.00, TRUE),
(8, 2, 'House Red Wine', '6oz pour', 'Drink', 8.00, TRUE),

(9, 3, 'Bibimbap', 'Mixed rice bowl with egg and veggies', 'Entree', 11.00, TRUE),
(10, 3, 'Bulgogi Tacos', 'Two flour tortillas, sesame slaw', 'Entree', 10.50, TRUE),
(11, 3, 'Kimchi', 'House-made, spicy', 'Side', 3.50, TRUE),
(12, 3, 'Banana Milk', 'Korean banana-flavored milk', 'Drink', 2.50, TRUE),

(13, 4, 'Classic Smash Burger', 'Double patty, american cheese', 'Entree', 10.00, TRUE),
(14, 4, 'Sweet Potato Fries', 'Large portion with chipotle dip', 'Side', 5.00, TRUE),
(15, 4, 'Vanilla Shake', 'Thick and creamy', 'Drink', 5.50, TRUE),

(16, 5, 'Butter Chicken', 'Creamy tomato curry with naan', 'Entree', 13.00, FALSE),
(17, 5, 'Samosa (2pc)', 'Potato and pea filling, mint chutney', 'Appetizer', 5.00, FALSE),
(18, 5, 'Mango Lassi', 'Yogurt and mango blend', 'Drink', 4.00, FALSE);

INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, delivery_address, status, notes, total_amount) VALUES
(1, 1, 1, '2025-04-01', '120 NW 5th Ave, Miami FL', 'delivered', NULL, 29.98),
(2, 2, 2, '2025-04-01', '88 Coral Way, Coral Gables FL', 'delivered', NULL, 27.50),
(3, 3, 3, '2025-04-02', '300 College Rd, Miami FL', 'confirmed', NULL, 21.50),
(4, 4, 4, '2025-04-02', '44 Ocean Dr, Miami Beach FL', 'preparing', NULL, 15.00),
(5, 5, 1, '2025-04-03', '11200 SW 8th St, Miami FL', 'pending', NULL, 16.50),
(6, 1, 3, '2025-04-03', '120 NW 5th Ave, Miami FL', 'cancelled', 'Order cancelled before preparation', 0.00);

INSERT INTO order_items (order_item_id, order_id, item_id, quantity, unit_price, line_total) VALUES
(1, 1, 1, 2, 12.99, 25.98),
(2, 1, 3, 1, 4.00, 4.00),

(3, 2, 5, 1, 13.50, 13.50),
(4, 2, 7, 1, 6.00, 6.00),
(5, 2, 8, 1, 8.00, 8.00),

(6, 3, 9, 1, 11.00, 11.00),
(7, 3, 10, 1, 10.50, 10.50),

(8, 4, 13, 1, 10.00, 10.00),
(9, 4, 14, 1, 5.00, 5.00),

(10, 5, 2, 1, 16.50, 16.50);
