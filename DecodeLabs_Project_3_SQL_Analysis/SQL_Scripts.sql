
-- DECODELABS DATA ANALYTICS PROJECT 3
-- SQL DATA ANALYSIS
-- Database: project3_analysis
-- Table: sales

USE project3_analysis;

-- TASK 1: SELECT QUERIES

-- Query 1: Retrieve all records
SELECT * FROM sales;

-- Query 2: Retrieve selected columns
SELECT Product, Quantity, UnitPrice, TotalPrice
FROM sales;

-- Query 3: Retrieve the first 20 records
SELECT * FROM sales
LIMIT 20;


-- TASK 2: WHERE FILTERING

-- Query 4: Completed orders
SELECT *
FROM sales
WHERE OrderStatus = 'Completed';

-- Query 5: Orders with quantity greater than 2
SELECT *
FROM sales
WHERE Quantity > 2;

-- Query 6: Records with TotalPrice greater than 500
SELECT *
FROM sales
WHERE TotalPrice > 500;


-- TASK 3: ORDER BY

-- Query 7: Sort by TotalPrice, highest first
SELECT *
FROM sales
ORDER BY TotalPrice DESC;

-- Query 8: List unique products alphabetically
SELECT DISTINCT Product
FROM sales
ORDER BY Product ASC;


-- TASK 4: GROUP BY

-- Query 9: Count records for each product
SELECT Product, COUNT(*) AS Number_of_Records
FROM sales
GROUP BY Product
ORDER BY Number_of_Records DESC;

-- Query 10: Total quantity by product
SELECT Product, SUM(Quantity) AS Total_Quantity_Sold
FROM sales
GROUP BY Product
ORDER BY Total_Quantity_Sold DESC;

-- Query 11: Total recorded value by product
SELECT Product, SUM(TotalPrice) AS Product_Total
FROM sales
GROUP BY Product
ORDER BY Product_Total DESC;


-- TASK 5: AGGREGATE FUNCTIONS

-- Query 12: Count all records
SELECT COUNT(*) AS Total_Records
FROM sales;

-- Query 13: Sum of TotalPrice
SELECT SUM(TotalPrice) AS Total_Value
FROM sales;

-- Query 14: Average TotalPrice
SELECT ROUND(AVG(TotalPrice), 2) AS Average_Order_Value
FROM sales;

-- Query 15: Combined summary
SELECT
    COUNT(*) AS Total_Records,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(TotalPrice) AS Total_Value,
    ROUND(AVG(TotalPrice), 2) AS Average_Order_Value
FROM sales;


-- TASK 6: HAVING

-- Query 16: Products with more than 10 units sold
SELECT
    Product,
    SUM(Quantity) AS Total_Quantity_Sold
FROM sales
GROUP BY Product
HAVING SUM(Quantity) > 10
ORDER BY Total_Quantity_Sold DESC;


-- TASK 7: PERCENTAGE CONTRIBUTION

-- Query 17: Each product's percentage contribution
SELECT
    Product,
    SUM(TotalPrice) AS Product_Total,
    ROUND(
        SUM(TotalPrice) * 100 /
        (SELECT SUM(TotalPrice) FROM sales),
        2
    ) AS Percentage_Contribution
FROM sales
GROUP BY Product
ORDER BY Percentage_Contribution DESC;
