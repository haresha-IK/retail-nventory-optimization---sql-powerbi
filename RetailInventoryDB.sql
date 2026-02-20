CREATE DATABASE RetailInventoryDB;
USE RetailInventoryDB;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2)
);

CREATE TABLE Inventory (
    ProductID INT,
    Store VARCHAR(50),
    StockQuantity INT,
    ReorderLevel INT,
    LastRestockDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Store VARCHAR(50),
    SaleDate DATE,
    QuantitySold INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Products (ProductID, ProductName, Category, CostPrice, SellingPrice) VALUES
(1, 'Anchor Full Cream Milk 400g', 'Dairy', 820.00, 950.00),
(2, 'Highland Fresh Milk 1L', 'Dairy', 350.00, 420.00),
(3, 'Kotmale Cheese Spread', 'Dairy', 480.00, 580.00),

(4, 'Munchee Chocolate Biscuit 200g', 'Snacks', 140.00, 200.00),
(5, 'Maliban Cream Cracker 500g', 'Snacks', 180.00, 250.00),
(6, 'Elephant House Potato Chips 100g', 'Snacks', 120.00, 180.00),
(7, 'Little Lion Cup Cake Pack', 'Snacks', 90.00, 150.00),

(8, 'Keells Samba Rice 1kg', 'Groceries', 190.00, 230.00),
(9, 'Prima Wheat Flour 1kg', 'Groceries', 210.00, 260.00),
(10, 'MD Tomato Sauce 400g', 'Groceries', 260.00, 340.00),
(11, 'MD Mixed Fruit Jam 450g', 'Groceries', 300.00, 380.00),

(12, 'Dilmah Green Tea 100g', 'Beverages', 420.00, 550.00),
(13, 'MD Orange Cordial 750ml', 'Beverages', 480.00, 620.00),
(14, 'Elephant House Cream Soda 1L', 'Beverages', 150.00, 220.00),
(15, 'Coca Cola 1.5L', 'Beverages', 260.00, 340.00);


INSERT INTO Inventory (ProductID, Store, StockQuantity, ReorderLevel, LastRestockDate) VALUES
(1, 'Colombo', 120, 100, '2024-01-10'),
(2, 'Colombo', 40, 60, '2024-01-12'),   -- Problem
(3, 'Kandy', 30, 50, '2024-01-08'),     -- Problem

(4, 'Colombo', 300, 150, '2024-01-15'),
(5, 'Kandy', 80, 100, '2024-01-09'),    -- Problem
(6, 'Galle', 60, 70, '2024-01-11'),     -- Problem
(7, 'Colombo', 200, 120, '2024-01-14'),

(8, 'Colombo', 500, 200, '2024-01-05'),
(9, 'Kandy', 90, 120, '2024-01-07'),    -- Problem
(10, 'Galle', 150, 100, '2024-01-06'),
(11, 'Colombo', 40, 80, '2024-01-04'),  -- Problem

(12, 'Colombo', 70, 60, '2024-01-10'),
(13, 'Galle', 20, 50, '2024-01-13'),    -- Problem
(14, 'Kandy', 180, 100, '2024-01-03'),
(15, 'Colombo', 35, 60, '2024-01-02');  -- Problem



INSERT INTO Sales (SaleID, ProductID, Store, SaleDate, QuantitySold) VALUES
(100, 1, 'Colombo', '2024-02-01', 25),
(101, 2, 'Colombo', '2024-02-01', 10),
(102, 3, 'Kandy', '2024-02-02', 5),

(103, 4, 'Colombo', '2024-02-02', 60),
(104, 5, 'Kandy', '2024-02-03', 15),
(105, 6, 'Galle', '2024-02-03', 12),
(106, 7, 'Colombo', '2024-02-04', 45),

(107, 8, 'Colombo', '2024-02-04', 80),
(108, 9, 'Kandy', '2024-02-05', 20),
(109, 10, 'Galle', '2024-02-05', 18),
(110, 11, 'Colombo', '2024-02-06', 8),

(111, 12, 'Colombo', '2024-02-06', 22),
(112, 13, 'Galle', '2024-02-07', 6),
(113, 14, 'Kandy', '2024-02-07', 40),
(114, 15, 'Colombo', '2024-02-08', 9);

SELECT *
FROM Inventory
WHERE StockQuantity < ReorderLevel;


SELECT 
    p.ProductName,
    SUM(s.QuantitySold * p.SellingPrice) AS TotalRevenue
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;


SELECT 
    p.ProductName,
    SUM(s.QuantitySold * p.SellingPrice) AS Revenue,
    SUM(s.QuantitySold * p.CostPrice) AS Cost,
    SUM(s.QuantitySold * (p.SellingPrice - p.CostPrice)) AS Profit
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Profit DESC;



SELECT 
    p.ProductName,
    SUM(s.QuantitySold) AS TotalSold,
    i.StockQuantity,
    SUM(s.QuantitySold) * 1.0 / i.StockQuantity AS InventoryTurnover
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID
JOIN Inventory i ON p.ProductID = i.ProductID
GROUP BY p.ProductName, i.StockQuantity
ORDER BY InventoryTurnover DESC;



SELECT *
FROM (
    SELECT 
        p.ProductName,
        SUM(s.QuantitySold) * 1.0 / i.StockQuantity AS InventoryTurnover
    FROM Sales s
    JOIN Products p ON s.ProductID = p.ProductID
    JOIN Inventory i ON p.ProductID = i.ProductID
    GROUP BY p.ProductName, i.StockQuantity
) AS t
WHERE InventoryTurnover < 0.20;