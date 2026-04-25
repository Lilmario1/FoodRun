DROP DATABASE IF EXISTS foodrun_db;
CREATE DATABASE foodrun_db;
USE foodrun_db;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS restaurants;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    default_address VARCHAR(200)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL UNIQUE,
    cuisine VARCHAR(50) NOT NULL,
    address VARCHAR(150) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    is_open BOOLEAN NOT NULL,
    CONSTRAINT chk_restaurant_rating
        CHECK (rating >= 0 AND rating <= 5)
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    description VARCHAR(200),
    category VARCHAR(50) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_menu_restaurant
        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    CONSTRAINT uq_restaurant_item
        UNIQUE (restaurant_id, item_name),
    CONSTRAINT chk_menu_price
        CHECK (price >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    delivery_address VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL,
    notes VARCHAR(200),
    total_amount DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_restaurant
        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    CONSTRAINT chk_order_status
        CHECK (status IN ('pending', 'confirmed', 'preparing', 'delivered', 'cancelled')),
    CONSTRAINT chk_total_amount
        CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    line_total DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_orderitems_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_orderitems_item
        FOREIGN KEY (item_id) REFERENCES menu_items(item_id),
    CONSTRAINT chk_quantity
        CHECK (quantity >= 1 AND quantity <= 20),
    CONSTRAINT chk_unit_price
        CHECK (unit_price >= 0),
    CONSTRAINT chk_line_total
        CHECK (line_total >= 0)
);
