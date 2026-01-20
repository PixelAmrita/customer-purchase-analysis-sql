-- Create Database
CREATE DATABASE customer_purchase_analysis;

USE customer_purchase_analysis;

CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE products (
	product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
	order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date date,
    total_amount DECIMAL(10,2)
);

ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE orders
ADD CONSTRAINT fk_product
FOREIGN KEY (product_id) REFERENCES products(product_id);


SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, product_id, @order_date, quantity, total_amount)
SET Order_Date = STR_TO_DATE(@order_date, '%Y/%m/%d');


TRUNCATE TABLE orders;

LOAD DATA LOCAL INFILE 
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, product_id, @order_date, quantity, total_amount)
SET order_date = STR_TO_DATE(@order_date, '%Y-%m-%d'); -- Changed slashes to dashes

SELECT * FROM Orders;
SELECT * FROM Products;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;


-- Basic Queries
-- 1. List all unique cities where your customers are located.
SELECT DISTINCT city
FROM customers;

-- 2. Products in Electronics category (sorted by price)
SELECT 
	product_name,
    category,
    price
FROM products
WHERE category = 'Electronics'
ORDER BY price DESC;


-- 3. Find all orders where the total_amount is greater than 500.
SELECT *
FROM orders
WHERE total_amount > 500;

-- Intermediate Analysis
 
 -- 1. Find the total amount spent by each customer.
SELECT 
	c.name, 
    COALESCE(SUM(o.total_amount),0) AS total_spent
FROM customers c
LEFT JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;


-- 2. Which product has been ordered the most in terms of total quantity?
SELECT 
	p.product_name,
    SUM(o.quantity) AS total_quantity
FROM products p 
JOIN orders o 
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 1;


-- 3. Calculate the total revenue generated from each city.
SELECT 
	c.city, 
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.city;

-- 4. List all customers who have placed more than 2 orders.
SELECT 
	c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id)  > 2;


-- 5. Find the total sales for the month of January 2024.
SELECT 
	SUM(total_amount) AS january_sales
FROM orders
WHERE order_date >= '2024-01-01' 
	AND order_date < '2024-02-01';
    
-- Advanced 

-- 1. Find which product category has generated the highest total revenue.
SELECT 
	p.category,
    SUM(o.total_amount) AS total_revenue
FROM products p 
JOIN orders o 
ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY SUM(o.total_amount) DESC
LIMIT 1;

-- 2. Identify any customers who have not placed any orders yet  
SELECT c.name
FROM customers c 
LEFT JOIN orders o 
ON c.customer_id = o.customer_id 
WHERE o.order_id IS NULL;

-- 3. Find products that have never been ordered
SELECT
	p.product_id,
    p.product_name
FROM products p
LEFT JOIN orders o
    ON p.product_id = o.product_id
WHERE o.product_id IS NULL; 

-- 4. Find the month-wise revenue trend
SELECT
	DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_amount) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;