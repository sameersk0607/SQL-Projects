#1 //Basic SELECT Queries//

-- Display all customers
SELECT * FROM Customers;

-- Display all products
SELECT * FROM Products;

-- Display all orders
SELECT * FROM Orders;



#2 WHERE Clause

-- Customers from Hyderabad
SELECT *
FROM Customers
WHERE city = 'Hyderabad';

-- Products costing more than ₹10,000
SELECT *
FROM Products
WHERE price > 10000;

-- Products with stock less than 50
SELECT *
FROM Products
WHERE stock < 50;


#3 ORDER BY

-- Products sorted by price (Highest First)
SELECT *
FROM Products
ORDER BY price DESC;

-- Customers sorted alphabetically
SELECT *
FROM Customers
ORDER BY customer_name ASC;

#4 Aggregate Functions

-- Total Revenue
SELECT SUM(total_amount) AS TotalRevenue
FROM Orders;

-- Average Product Price
SELECT AVG(price) AS AveragePrice
FROM Products;

-- Maximum Product Price
SELECT MAX(price) AS HighestPrice
FROM Products;

-- Minimum Product Price
SELECT MIN(price) AS LowestPrice
FROM Products;

-- Total Number of Customers
SELECT COUNT(*) AS TotalCustomers
FROM Customers;

#5 INNER JOIN

-- Customer Name with Order Details
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

#6 Multiple Table JOIN

SELECT
    c.customer_name,
    p.product_name,
    od.quantity,
    od.price
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN OrderDetails od
ON o.order_id = od.order_id
JOIN Products p
ON od.product_id = p.product_id;

#7 GROUP BY

SELECT
    customer_id,
    SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id;

#8 GROUP BY + HAVING

SELECT
    customer_id,
    SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 50000;

#9 Top Spending Customers

SELECT
    c.customer_name,
    SUM(o.total_amount) AS TotalSpent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY TotalSpent DESC;

#10 Best Selling Products

SELECT
    p.product_name,
    SUM(od.quantity) AS QuantitySold
FROM Products p
JOIN OrderDetails od
ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY QuantitySold DESC;


#11 Window Functions
    ->Rank customers

SELECT
    c.customer_name,
    SUM(o.total_amount) AS TotalSpent,
    RANK() OVER(
        ORDER BY SUM(o.total_amount) DESC
    ) AS CustomerRank
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_name;

->Row Number

SELECT
    product_name,
    price,
    ROW_NUMBER() OVER(
        ORDER BY price DESC
    ) AS RowNum
FROM Products;
