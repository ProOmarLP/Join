USE Salestraining;

-- Task 1 — Count Orders for Each Customer
SELECT
    Customer.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 2 — Calculate Total Sales for Each Customer
SELECT
    Customer.CustomerName,
    SUM(Orders.TotalAmount) AS TotalSales
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 3 — Find the Average Order Amount
SELECT
    Customer.CustomerName,
    AVG(Orders.TotalAmount) AS AverageOrder
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 4 — Find the Largest Order for Each Customer
SELECT
    Customer.CustomerName,
    MAX(Orders.TotalAmount) AS LargestOrder
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 5 — Find the Smallest Order for Each Customer
SELECT
    Customer.CustomerName,
    MIN(Orders.TotalAmount) AS SmallestOrder
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 6 — Show Customer, Order Count, and Total Sales
SELECT
    Customer.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders,
    SUM(Orders.TotalAmount) AS TotalSales
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 7 — Show Minimum and Maximum Order
SELECT
    Customer.CustomerName,
    MIN(Orders.TotalAmount) AS MinimumOrder,
    MAX(Orders.TotalAmount) AS MaximumOrder
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;

-- Task 8 — Customer Sales Summary
SELECT
    Customer.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders,
    SUM(Orders.TotalAmount) AS TotalSales,
    AVG(Orders.TotalAmount) AS AverageOrder,
    MIN(Orders.TotalAmount) AS MinimumOrder,
    MAX(Orders.TotalAmount) AS MaximumOrder
FROM Customer
INNER JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
GROUP BY Customer.CustomerName;