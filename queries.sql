CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address TEXT
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john@example.com', '123 Main St, New York'),
('Jane Smith', 'jane@example.com', '456 Oak Ave, Los Angeles'),
('Bob Johnson', 'bob@example.com', '789 Pine Rd, Chicago'),
('Alice Brown', 'alice@example.com', '101 Elm St, Miami');


INSERT INTO products (name, price, description) VALUES
('Product A', 29.99, 'High-quality product A'),
('Product B', 39.99, 'Premium product B'),
('Product C', 25.00, 'Standard product C'),
('Product D', 59.99, 'Deluxe product D'),
('Product E', 19.99, 'Basic product E');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 15 DAY, 129.97),
(2, CURDATE() - INTERVAL 45 DAY, 79.98),
(1, CURDATE() - INTERVAL 5 DAY, 59.99),
(3, CURDATE() - INTERVAL 10 DAY, 199.95),
(4, CURDATE() - INTERVAL 35 DAY, 45.00),
(1, CURDATE() - INTERVAL 2 DAY, 89.97);

SELECT DISTINCT c.* 
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

UPDATE products 
SET price = 45.00 
WHERE name = 'Product C';

ALTER TABLE products
ADD COLUMN discount DECIMAL(5, 2) DEFAULT 0.00;

SELECT * FROM products
ORDER BY price DESC
LIMIT 3;

SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.total_amount > 0;

SELECT c.name, o.order_date, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT * FROM orders
WHERE total_amount > 150.00;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 29.99), 
(1, 3, 1, 25.00),  
(2, 2, 2, 39.99),  
(3, 4, 1, 59.99),  
(4, 4, 3, 59.99), 
(6, 1, 3, 29.99);

SELECT AVG(total_amount) AS average_order_total
FROM orders;

SELECT 
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    p.name AS product_name,
    oi.quantity,
    oi.price AS unit_price,
    (oi.quantity * oi.price) AS item_total,
    o.total_amount AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
ORDER BY o.order_date DESC;
