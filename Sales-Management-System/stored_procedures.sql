
DELIMITER $$

-- Get Orders by Customer
CREATE PROCEDURE GetCustomerOrders(IN cust_id INT)
BEGIN
    SELECT
        o.order_id,
        o.order_date,
        o.total_amount
    FROM Orders o
    WHERE o.customer_id = cust_id;
END $$

-- Get Products Above a Price
CREATE PROCEDURE GetProductsAbovePrice(IN min_price DECIMAL(10,2))
BEGIN
    SELECT *
    FROM Products
    WHERE price > min_price;
END $$

DELIMITER ;
