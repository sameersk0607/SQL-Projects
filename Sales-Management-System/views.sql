
-- View 1: Customer Orders Summary
CREATE VIEW CustomerOrderSummary AS
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

-- View 2: Product Sales Summary
CREATE VIEW ProductSalesSummary AS
SELECT
    p.product_name,
    SUM(od.quantity) AS TotalQuantitySold,
    SUM(od.quantity * od.price) AS TotalSales
FROM Products p
JOIN OrderDetails od
ON p.product_id = od.product_id
GROUP BY p.product_name;

-- View 3: Payment Details
CREATE VIEW PaymentDetails AS
SELECT
    o.order_id,
    c.customer_name,
    p.payment_method,
    p.amount,
    p.payment_date
FROM Payments p
JOIN Orders o
ON p.order_id = o.order_id
JOIN Customers c
ON o.customer_id = c.customer_id;
