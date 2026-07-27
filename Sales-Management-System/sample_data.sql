
-- Insert Customers
INSERT INTO Customers (customer_name, email, phone, city) VALUES
('Rahul Sharma', 'rahul@example.com', '9876543210', 'Hyderabad'),
('Priya Reddy', 'priya@example.com', '9123456780', 'Bengaluru'),
('Arjun Kumar', 'arjun@example.com', '9988776655', 'Chennai'),
('Sneha Patel', 'sneha@example.com', '9090909090', 'Mumbai'),
('Kiran Rao', 'kiran@example.com', '9876501234', 'Pune');

-- Insert Products
INSERT INTO Products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 65000.00, 20),
('Wireless Mouse', 'Electronics', 1200.00, 100),
('Keyboard', 'Electronics', 1800.00, 80),
('Office Chair', 'Furniture', 7500.00, 30),
('Monitor', 'Electronics', 15000.00, 40);

-- Insert Orders
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2026-01-10', 66200.00),
(2, '2026-01-12', 15000.00),
(3, '2026-01-15', 8700.00),
(1, '2026-01-20', 1200.00),
(5, '2026-01-22', 65000.00);

-- Insert Order Details
INSERT INTO OrderDetails (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 65000.00),
(1, 2, 1, 1200.00),
(2, 5, 1, 15000.00),
(3, 4, 1, 7500.00),
(3, 3, 1, 1200.00),
(4, 2, 1, 1200.00),
(5, 1, 1, 65000.00);

-- Insert Payments
INSERT INTO Payments (order_id, payment_date, payment_method, amount) VALUES
(1, '2026-01-10', 'Credit Card', 66200.00),
(2, '2026-01-12', 'UPI', 15000.00),
(3, '2026-01-15', 'Debit Card', 8700.00),
(4, '2026-01-20', 'Cash', 1200.00),
(5, '2026-01-22', 'Net Banking', 65000.00);
