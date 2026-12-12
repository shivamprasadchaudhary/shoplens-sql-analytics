
-- Query 1: Display all customers

SELECT *
FROM customers;


-- Query 2: Find customers from Delhi

SELECT customer_name, email, city
FROM customers
WHERE city = 'Delhi';


-- Query 3: Display unique customer cities

SELECT DISTINCT city
FROM customers
ORDER BY city;


-- Query 4: Products costing more than 2000

SELECT product_name, category, price
FROM products
WHERE price > 2000;

-- Query 5: Display products from Books category

SELECT product_name, price
FROM products
WHERE category = 'Books';

-- Query 6: Display the five most expensive products

SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;

-- Query 7: Find orders placed by Delhi customers

SELECT
    o.order_id,
    c.customer_name,
    c.city,
    o.order_date,
    o.quantity
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.city = 'Delhi';


-- Query 8: Calculate the total value of each order

SELECT
    o.order_id,
    p.product_name,
    p.price,
    o.quantity,
    (p.price * o.quantity) AS line_total
FROM orders o
JOIN products p
ON o.product_id = p.product_id
ORDER BY line_total DESC;













