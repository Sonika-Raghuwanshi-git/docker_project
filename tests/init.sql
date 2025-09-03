-- -- Create a dedicated database
-- CREATE DATABASE universitydb;

-- -- Connect to it (this works in Docker init scripts)
-- \c universitydb;

-- Create schema
CREATE SCHEMA IF NOT EXISTS ecommerce;

-- Users table
CREATE TABLE ecommerce.users (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories table
CREATE TABLE ecommerce.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE
);

-- Products table
CREATE TABLE ecommerce.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    category_id INT REFERENCES ecommerce.categories(category_id),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

-- Orders table
CREATE TABLE ecommerce.orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES ecommerce.users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending'
);

-- Order Items table
CREATE TABLE ecommerce.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES ecommerce.orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES ecommerce.products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(10,2) NOT NULL CHECK (price > 0)
);

-- Sample Data
INSERT INTO ecommerce.users (first_name, last_name, email, password) VALUES
('Alice', 'Smith', 'alice@example.com', 'hashed_password1'),
('Bob', 'Johnson', 'bob@example.com', 'hashed_password2'),
('Charlie', 'Lee', 'charlie@example.com', 'hashed_password3');

INSERT INTO ecommerce.categories (category_name) VALUES
('Electronics'),
('Books'),
('Clothing');

INSERT INTO ecommerce.products (product_name, description, price, category_id, stock) VALUES
('Smartphone', 'Latest Android smartphone', 699.99, 1, 50),
('Laptop', 'High performance laptop', 1299.99, 1, 30),
('Novel', 'Bestselling novel', 19.99, 2, 100),
('T-Shirt', 'Cotton t-shirt', 9.99, 3, 200);

INSERT INTO ecommerce.orders (user_id, status) VALUES
(1, 'Completed'),
(2, 'Pending');

INSERT INTO ecommerce.order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 699.99),
(1, 3, 2, 19.99),
(2, 4, 3, 9.99);
