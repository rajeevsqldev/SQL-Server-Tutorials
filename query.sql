-- 1. Create a new database
CREATE DATABASE shop_db;
USE shop_db;

-- 2. Create a table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- 3. Insert records
INSERT INTO Products (ProductName, Category, Price, Stock)
VALUES
('Laptop', 'Electronics', 65000.00, 10),
('Smartphone', 'Electronics', 25000.00, 25),
('Table', 'Furniture', 8000.00, 15),
('Chair', 'Furniture', 3000.00, 40),
('Shoes', 'Fashion', 2000.00, 50);

-- 4. Update records
-- Example: Increase price of all Electronics by 5%
UPDATE Products
SET Price = Price * 1.05
WHERE Category = 'Electronics';

-- Example: Reduce stock of Shoes after a sale
UPDATE Products
SET Stock = Stock - 5
WHERE ProductName = 'Shoes';

-- 5. Retrieve records
-- Get all products
SELECT * FROM Products;

-- Get products with price above 10,000
SELECT ProductName, Category, Price
FROM Products
WHERE Price > 10000;

-- Get furniture items
SELECT ProductID, ProductName, Stock
FROM Products
WHERE Category = 'Furniture';
