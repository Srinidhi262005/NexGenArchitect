-- Manual Database Creation
CREATE DATABASE IF NOT EXISTS productdb;
USE productdb;

-- Table Creation
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Sample Data
INSERT INTO products (name, price) VALUES 
('Laptop', 55000.00),
('Mouse', 799.00),
('Keyboard', 1499.00);

-- Verification
SELECT * FROM products;
