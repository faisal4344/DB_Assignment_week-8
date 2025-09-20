-- ==========================================
-- Inventory Tracking Database
-- Ready for submission
-- ==========================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS inventory_db;
USE inventory_db;

-- 2. Categories Table
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
);

-- 3. Suppliers Table
CREATE TABLE Suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

-- 4. Products Table
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    quantity_in_stock INT DEFAULT 0,
    price DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
        ON DELETE SET NULL,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
        ON DELETE SET NULL
);

-- 5. Stock Transactions Table
CREATE TABLE Stock_Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type ENUM('IN','OUT') NOT NULL,
    quantity INT NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON DELETE CASCADE
);

-- ==========================================
-- Sample Data Insertion
-- ==========================================

-- Categories
INSERT INTO Categories (name, description) VALUES
('Electronics', 'Electronic items and gadgets'),
('Stationery', 'Office and school supplies'),
('Furniture', 'Office and home furniture');

-- Suppliers
INSERT INTO Suppliers (name, contact_name, email, phone) VALUES
('Tech Supplies Co.', 'Alice Johnson', 'alice@techsupplies.com', '123-456-7890'),
('Office Essentials', 'Bob Smith', 'bob@officeessentials.com', '234-567-8901'),
('Home Comforts', 'Cathy Lee', 'cathy@homecomforts.com', '345-678-9012');

-- Products
INSERT INTO Products (name, category_id, supplier_id, quantity_in_stock, price) VALUES
('Laptop', 1, 1, 50, 1200.00),
('Printer Paper Pack', 2, 2, 200, 15.50),
('Office Chair', 3, 3, 30, 85.75);

-- Stock Transactions
INSERT INTO Stock_Transactions (product_id, transaction_type, quantity, remarks) VALUES
(1, 'IN', 50, 'Initial stock'),
(2, 'IN', 200, 'Initial stock'),
(3, 'IN', 30, 'Initial stock'),
(1, 'OUT', 5, 'Sold 5 laptops'),
(2, 'OUT', 20, 'Used for office printing'),
(3, 'OUT', 2, 'Damaged items');

-- ==========================================
-- End of Inventory Tracking Database
-- ==========================================
