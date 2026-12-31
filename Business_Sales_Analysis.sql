SELECT VERSION();
# Create Database
CREATE DATABASE Business_Sales_Analysis;
USE Business_Sales_Analysis;
SHOW DATABASES;

USE Business_Sales_Analysis;

-- 1. Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    registration_date DATE
);

-- 2. Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- 3. Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 4. Order Details Table
CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

SHOW TABLES;

USE Business_Sales_Analysis;

INSERT INTO Customers
(customer_name, email, city, country, registration_date)
VALUES
('Aarav Sharma', 'aarav@gmail.com', 'Mumbai', 'India', '2024-01-15'),
('Sara Khan', 'sara@gmail.com', 'Delhi', 'India', '2024-02-20'),
('Rahul Mehta', 'rahul@gmail.com', 'Pune', 'India', '2024-03-10'),
('Aisha Patel', 'aisha@gmail.com', 'Ahmedabad', 'India', '2024-04-05'),
('Zoya Shaikh', 'zoya@gmail.com', 'Mumbai', 'India', '2024-05-12'),
('Rohan Verma', 'rohan@gmail.com', 'Bangalore', 'India', '2024-06-18'),
('Fatima Ali', 'fatima@gmail.com', 'Hyderabad', 'India', '2024-07-22'),
('Arjun Rao', 'arjun@gmail.com', 'Chennai', 'India', '2024-08-14'),
('Mariam Sheikh', 'mariam@gmail.com', 'Mumbai', 'India', '2024-09-09'),
('Kabir Singh', 'kabir@gmail.com', 'Jaipur', 'India', '2024-10-01');

INSERT INTO Products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000, 20),
('Smartphone', 'Electronics', 25000, 35),
('Headphones', 'Electronics', 2000, 50),
('Office Chair', 'Furniture', 7500, 15),
('Desk', 'Furniture', 12000, 10),
('Notebook', 'Stationery', 100, 200),
('Pen Set', 'Stationery', 250, 150),
('Smart Watch', 'Electronics', 8000, 25),
('Backpack', 'Accessories', 1500, 40),
('Monitor', 'Electronics', 15000, 18);

SELECT * FROM Customers;

SELECT * FROM Products;

INSERT INTO Orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-05', 'Delivered'),
(2, '2025-01-08', 'Delivered'),
(3, '2025-01-12', 'Pending'),
(4, '2025-01-15', 'Delivered'),
(5, '2025-02-02', 'Delivered'),
(6, '2025-02-10', 'Cancelled'),
(7, '2025-02-15', 'Delivered'),
(8, '2025-03-01', 'Delivered'),
(9, '2025-03-05', 'Pending'),
(10, '2025-03-12', 'Delivered'),
(1, '2025-03-18', 'Delivered'),
(2, '2025-04-02', 'Delivered'),
(3, '2025-04-10', 'Delivered'),
(5, '2025-04-15', 'Pending'),
(7, '2025-04-20', 'Delivered');

INSERT INTO Order_Details
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 8, 1, 8000),
(3, 4, 2, 7500),
(4, 5, 1, 12000),
(4, 6, 5, 100),
(5, 1, 1, 55000),
(5, 9, 2, 1500),
(6, 10, 1, 15000),
(7, 2, 2, 25000),
(7, 3, 1, 2000),
(8, 8, 2, 8000),
(8, 7, 4, 250),
(9, 4, 1, 7500),
(10, 5, 2, 12000),
(11, 1, 1, 55000),
(12, 10, 1, 15000),
(13, 2, 1, 25000),
(14, 9, 3, 1500),
(15, 3, 2, 2000);

SELECT * FROM Orders;

SELECT * FROM Order_Details;

USE Business_Sales_Analysis;

SELECT *
FROM Customers
WHERE city = 'Mumbai';

SELECT *
FROM Products
WHERE price > 5000;

SELECT *
FROM Products
ORDER BY price DESC;

SELECT *
FROM Products
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM Orders
WHERE order_status = 'Completed';

SELECT COUNT(*) AS Total_Customers
FROM Customers;

SELECT AVG(price) AS Average_Price
FROM Products;

SELECT MAX(price) AS Highest_Price
FROM Products;

SELECT category, COUNT(*) AS Total_Products
FROM Products
GROUP BY category;

SELECT category, AVG(price) AS Average_Price
FROM Products
GROUP BY category;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT
    o.order_id,
    p.product_name,
    p.category,
    od.quantity,
    od.unit_price
FROM Orders o
INNER JOIN Order_Details od
ON o.order_id = od.order_id
INNER JOIN Products p
ON od.product_id = p.product_id;

SELECT
    order_id,
    SUM(quantity * unit_price) AS Total_Sales
FROM Order_Details
GROUP BY order_id;

SELECT
    SUM(quantity * unit_price) AS Total_Revenue
FROM Order_Details;

SELECT
    p.product_name,
    SUM(od.quantity) AS Total_Quantity_Sold
FROM Products p
INNER JOIN Order_Details od
ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY Total_Quantity_Sold DESC;

SELECT
    c.customer_name,
    SUM(od.quantity * od.unit_price) AS Total_Spending
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Details od
ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spending DESC
LIMIT 5;

SELECT
    p.product_name,
    SUM(od.quantity * od.unit_price) AS Total_Revenue
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Revenue DESC
LIMIT 5;

SELECT
    p.category,
    SUM(od.quantity * od.unit_price) AS Category_Revenue
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY Category_Revenue DESC;

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS Sales_Month,
    SUM(od.quantity * od.unit_price) AS Monthly_Revenue
FROM Orders o
JOIN Order_Details od
ON o.order_id = od.order_id
GROUP BY Sales_Month
ORDER BY Sales_Month;

SELECT
    c.customer_name
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;