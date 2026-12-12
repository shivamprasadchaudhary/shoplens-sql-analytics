

-- -- Inserting 15 sample customers

INSERT INTO customers
(customer_name, email, city)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Delhi'),
('Amit Verma', 'amit@gmail.com', 'Mumbai'),
('Priya Singh', 'priya@gmail.com', 'Jaipur'),
('Neha Patel', 'neha@gmail.com', 'Ahmedabad'),
('Arjun Mehta', 'arjun@gmail.com', 'Pune'),
('Sneha Gupta', 'sneha@gmail.com', 'Lucknow'),
('Rohan Kumar', 'rohan@gmail.com', 'Patna'),
('Ananya Das', 'ananya@gmail.com', 'Kolkata'),
('Vikram Joshi', 'vikram@gmail.com', 'Indore'),
('Kavya Reddy', 'kavya@gmail.com', 'Hyderabad'),
('Sahil Khan', 'sahil@gmail.com', 'Bhopal'),
('Pooja Mishra', 'pooja@gmail.com', 'Varanasi'),
('Karan Malhotra', 'karan@gmail.com', 'Chandigarh'),
('Meera Nair', 'meera@gmail.com', 'Kochi'),
('Aditya Roy', 'aditya@gmail.com', 'Bengaluru');
SELECT * FROM customers;

-- Inserting 20 products
-- 4 categories, 5 products each


INSERT INTO products
(product_name, category, price)
VALUES

-- Electronics
('Laptop', 'Electronics', 55000.00),
('Smartphone', 'Electronics', 25000.00),
('Headphones', 'Electronics', 1500.00),
('Keyboard', 'Electronics', 1200.00),
('Smartwatch', 'Electronics', 3500.00),

-- Clothing
('T-Shirt', 'Clothing', 599.00),
('Jeans', 'Clothing', 1499.00),
('Jacket', 'Clothing', 2499.00),
('Sneakers', 'Clothing', 2999.00),
('Hoodie', 'Clothing', 1299.00),

-- Home & Kitchen
('Mixer Grinder', 'Home & Kitchen', 3500.00),
('Electric Kettle', 'Home & Kitchen', 1200.00),
('Dinner Set', 'Home & Kitchen', 2200.00),
('Cookware Set', 'Home & Kitchen', 4500.00),
('Water Bottle', 'Home & Kitchen', 499.00),

-- Books
('SQL for Beginners', 'Books', 450.00),
('Python Programming', 'Books', 550.00),
('Database Systems', 'Books', 650.00),
('Web Development', 'Books', 500.00),
('Data Structures', 'Books', 600.00);

SELECT * FROM products;

-- ShopLens: Inserting 40 sample orders

INSERT INTO orders
(customer_id, product_id, quantity, order_date)
VALUES

(1, 1, 1, '2026-01-05'),
(2, 3, 2, '2026-01-06'),
(3, 2, 1, '2026-01-07'),
(4, 6, 3, '2026-01-08'),
(5, 4, 1, '2026-01-09'),
(6, 7, 2, '2026-01-10'),
(7, 8, 1, '2026-01-11'),
(8, 16, 2, '2026-01-12'),
(9, 10, 1, '2026-01-13'),
(10, 11, 1, '2026-01-14'),

(11, 12, 2, '2026-01-15'),
(12, 13, 1, '2026-01-16'),
(13, 14, 1, '2026-01-17'),
(14, 15, 3, '2026-01-18'),
(15, 17, 2, '2026-01-19'),
(1, 18, 1, '2026-01-20'),
(2, 19, 2, '2026-01-21'),
(3, 20, 1, '2026-01-22'),
(4, 5, 1, '2026-01-23'),
(5, 9, 2, '2026-01-24'),

(6, 1, 1, '2026-02-01'),
(7, 2, 2, '2026-02-02'),
(8, 3, 1, '2026-02-03'),
(9, 4, 3, '2026-02-04'),
(10, 5, 1, '2026-02-05'),
(11, 6, 2, '2026-02-06'),
(12, 7, 1, '2026-02-07'),
(13, 8, 2, '2026-02-08'),
(14, 9, 1, '2026-02-09'),
(15, 10, 1, '2026-02-10'),

(1, 11, 2, '2026-02-11'),
(2, 12, 1, '2026-02-12'),
(3, 13, 3, '2026-02-13'),
(4, 14, 1, '2026-02-14'),
(5, 15, 2, '2026-02-15'),
(6, 16, 1, '2026-02-16'),
(7, 17, 2, '2026-02-17'),
(8, 18, 1, '2026-02-18'),
(9, 19, 2, '2026-02-19'),
(10, 20, 1, '2026-02-20');

SELECT * FROM orders;

