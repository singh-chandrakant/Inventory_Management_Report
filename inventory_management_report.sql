
-- Inventory Management Report - MySQL Project Script

-- Drop existing tables if they exist
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS suppliers;

-- Create Suppliers Table
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100),
    contact_info VARCHAR(100)
);

-- Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    supplier_id INT,
    reorder_level INT NOT NULL,
    price DECIMAL(10,2),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Create Warehouses Table
CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(100),
    capacity INT
);

-- Create Inventory Table
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    quantity INT NOT NULL,
    warehouse_id INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);

-- Insert Sample Suppliers
INSERT INTO suppliers (supplier_name, contact_info) VALUES
('ABC Traders', 'abc@example.com'),
('Global Supplies', 'global@example.com');

-- Insert Sample Products
INSERT INTO products (product_name, category, supplier_id, reorder_level, price) VALUES
('Laptop', 'Electronics', 1, 10, 50000),
('Mouse', 'Electronics', 1, 50, 500),
('Chair', 'Furniture', 2, 20, 2500);

-- Insert Sample Warehouses
INSERT INTO warehouses (location, capacity) VALUES
('Mumbai', 5000),
('Delhi', 3000);

-- Insert Sample Inventory
INSERT INTO inventory (product_id, quantity, warehouse_id, last_updated) VALUES
(1, 8, 1, '2025-05-01'),
(2, 60, 1, '2025-07-10'),
(3, 15, 2, '2025-04-15');

-- Stock Aging Report
SELECT p.product_name, i.quantity, 
       DATEDIFF(NOW(), i.last_updated) AS days_in_stock
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE DATEDIFF(NOW(), i.last_updated) > 90;

-- Reorder Alerts
SELECT p.product_name, i.quantity, p.reorder_level
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE i.quantity < p.reorder_level;

-- Warehouse Insights
SELECT w.location, COUNT(i.product_id) AS total_products, 
       SUM(i.quantity) AS total_stock
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
GROUP BY w.location;
