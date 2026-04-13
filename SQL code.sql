CREATE DATABASE ecommerce_project;
USE ecommerce_project;

CREATE TABLE ecommerce_data (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice FLOAT,
    CustomerID INT,
    Country VARCHAR(50),
    TotalPrice FLOAT
);

ALTER TABLE ecommerce
ADD COLUMN TotalPrice FLOAT;
SET SQL_SAFE_UPDATES = 0;
UPDATE ecommerce
SET TotalPrice = Quantity * UnitPrice


# Total Revenue
SELECT SUM(TotalPrice) AS total_revenue
FROM ecommerce;

# Top Customers
SELECT 
    CustomerID,
    SUM(Quantity * UnitPrice) AS total_spent
FROM ecommerce
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;

# Purchase Frequency
SELECT 
    CustomerID,
    COUNT(DISTINCT 'Invoice No') AS total_orders
FROM ecommerce
GROUP BY CustomerID
ORDER BY total_orders DESC;

# Top Products
SELECT 
    Description,
    SUM(Quantity * UnitPrice) AS total_sales
FROM ecommerce
GROUP BY Description
ORDER BY total_sales DESC
LIMIT 10;

# Monthly Sales Trend
SELECT 
    DATE_FORMAT(STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i'), '%Y-%m') AS month,
    SUM(Quantity * UnitPrice) AS total_sales
FROM ecommerce
GROUP BY month
ORDER BY month;

# Sales by country
SELECT 
    Country,
    SUM(TotalPrice) AS total_sales
FROM ecommerce
GROUP BY Country
ORDER BY total_sales DESC;

# High-value customers:
SELECT 
    CustomerID,
    SUM(TotalPrice) AS total_spent
FROM ecommerce
GROUP BY CustomerID
HAVING total_spent > 10000
ORDER BY total_spent DESC;