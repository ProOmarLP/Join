#Exercise 1 — Show All Customers and Their Orders

USE SalesTraining;

SELECT
    Customer.CustomerName,
    Orders.OrderID,
    Orders.OrderDate
FROM Customer
LEFT JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID;
    
#EX2
SELECT
	Customer.CustomerName,
    Customer.City,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customer
LEFT JOIN Orders
	ON Customer.CustomerID = Orders.CustomerID;
    
#Exercise 3 — Show Customers from Dallas
SELECT
    Customer.CustomerName,
    Customer.City,
    Orders.OrderID,
    Orders.OrderDate
FROM Customer
LEFT JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
WHERE Customer.City = 'Dallas';

#Exercise 4 — Find Customers Without Orders
SELECT
    Customer.CustomerID,
    Customer.CustomerName,
    Customer.City,
    Orders.OrderID
FROM Customer
LEFT JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;

#Exercise 5 — Show Customers and Orders Above $300
SELECT
    Customer.CustomerName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customer
LEFT JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
    AND Orders.TotalAmount > 300;

#Exercise 6 — Show Customers, State, and Their Orders
SELECT
    Customer.CustomerName,
    Customer.State,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Customer
LEFT JOIN Orders
    ON Customer.CustomerID = Orders.CustomerID
ORDER BY
    Customer.CustomerName,
    Orders.OrderDate;