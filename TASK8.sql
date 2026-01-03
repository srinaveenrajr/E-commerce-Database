-- Create ecommerce database
CREATE DATABASE ecommerce;

-- Use the database
USE ecommerce;

-- Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,    -- Unique customer id
    name VARCHAR(100) NOT NULL,           -- Customer name
    email VARCHAR(100) UNIQUE NOT NULL,   -- Customer email
    address VARCHAR(255)                  -- Customer address
);

-- Create products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,    -- Unique product id
    name VARCHAR(100) NOT NULL,           -- Product name
    price DECIMAL(10,2) NOT NULL,         -- Product price
    description TEXT                      -- Product description
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,    -- Unique order id
    customer_id INT,                       
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id) -- Foreign key referencing customers
);

INSERT INTO customers (name, email, address) VALUES
('Virat Kohli', 'viratkohli@gmail.com', 'Bangalore'),
('Mahendra Singh Dhoni', 'msdhoni@gmail.com', 'Chennai'),
('Mohammed Shami', 'mshami@gmail.com', 'Delhi'),
('Rohit Sharma', 'rohit@gmail.com', 'Mumbai'),
('Shubman Ghill', 'ghill@gmail.com', 'Ahmedabad'),
('KL Rahul', 'klrahul@gmail.com', 'Lucknow'),
('Ravindra Jadeja', 'jadeja@gmail.com', 'Chennai'),
('Ravichandran Ashwin', 'ashwin@gmail.com', 'Chennai'),
('Sachin Tendulkar', 'sachin@gmail.com', 'Mumbai'),
('Yuvaraj singh', 'yuvaraj@gmail.com', 'Delhi');

INSERT INTO products (name, price, description) VALUES
('Shoe', 1500.00, 'Comfortable footwear for all sports'),
('Cricket Bat', 3500.00, 'Professional wooden cricket bat'),
('Cricket ball', 450.00, 'Leather cricket ball for matches'),
('Helmets', 2200.00, 'Protective sports helmet'),
('Gloves', 900.00, 'Grip-enhanced sports gloves'),
('Product C', 10.00, 'This is Product C description'),
('Product A', 100.00, 'This is Product A description'),
('Jerseys', 1200.00, 'Breathable team sports jersey');


INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-12-01', 2200.00),
(2, '2025-11-06', 100.00),
(3, '2025-11-05', 3500.00),
(3, '2025-11-07', 2200.00),
(5, '2025-11-11', 3500.00),
(4, '2025-11-23', 450.00),
(9, '2025-11-26', 1200.00),
(10, '2025-10-07', 100.00),
(8, '2025-12-07', 3500.00),
(7, '2025-12-09', 1500.00),
(6, '2025-11-09', 1200.00),
(5, '2025-11-10', 450.00),
(10, '2025-11-13', 900.00),
(8, '2025-11-14', 1200.00),
(2, '2025-11-22', 900.00);


-- 1. Customers who placed orders in last 30 days
	SELECT DISTINCT c.*
	FROM customers c
	JOIN orders o ON c.id = o.customer_id
	WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- 2. Total spending by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

-- 3. Update price of Product C ()
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- 4. Add discount column to products
ALTER TABLE products 
ADD Discount decimal(5,2) NULL ;

-- 5. Top 3 highest priced products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- 7. Customer name and order date
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- 8. Orders greater than 150
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- 10.  Average total amount of all orders
SELECT AVG(total_amount) AS average_order_amount
FROM orders;


-- 9. Create order_items table , This is required because one order can contain multiple products.
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,     -- Unique id
    order_id INT,                          -- Reference order
    product_id INT,                        -- Reference product
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Sample order_items data
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),   -- Virat bought 2 Shoes
(2, 7, 1),   -- Dhoni bought 1 Product A
(3, 2, 1),   -- Shami bought 1 Cricket Bat
(4, 1, 1),   -- Shami bought 1 Shoe
(5, 7, 3),   -- Shubman bought 3 Product A
(6, 3, 4),   -- Rohit bought 4 Cricket balls
(7, 8, 1),   -- Sachin bought 1 Jersey
(8, 5, 2),   -- Yuvaraj bought 2 Gloves
(9, 7, 2),   -- Ashwin bought 2 Product A
(10, 4, 1),  -- Jadeja bought 1 Helmet
(11, 7, 1),  -- Rahul bought 1 Product A
(12, 6, 1);  -- Product C ordered


-- 6. Customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- Select all tables 
SELECT * FROM customers;
SELECT * FROM products ;
SELECT * FROM orders ;
SELECT * FROM order_items;
