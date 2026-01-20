\# Customer Purchase Analysis (SQL Project)



\## 📌 Project Overview

This project analyzes customer purchasing behavior using SQL.  

The goal is to understand sales performance, customer activity, product demand, and revenue trends using structured query language (MySQL).



This project is designed to demonstrate \*\*SQL fundamentals, joins, aggregations, and analytical thinking\*\*, suitable for entry-level Data Analyst roles.



---



\## 🗂️ Dataset Description

The project uses three CSV files:



\### 1️⃣ customers.csv

\- customer\_id

\- name

\- email

\- city

\- country



\### 2️⃣ products.csv

\- product\_id

\- product\_name

\- category

\- price



\### 3️⃣ orders.csv

\- order\_id

\- customer\_id

\- product\_id

\- quantity

\- order\_date

\- total\_amount



---



\## 🛠️ Tools \& Technologies

\- \*\*Database:\*\* MySQL 8.0  

\- \*\*Query Tool:\*\* MySQL Workbench  

\- \*\*Data Format:\*\* CSV  

\- \*\*Language:\*\* SQL  



---



\## 🏗️ Database Schema

The database consists of three tables:

\- `customers`

\- `products`

\- `orders`



Relationships:

\- Each order is linked to one customer and one product.

\- Data is loaded using `LOAD DATA LOCAL INFILE`.



---



\## 🔍 Key SQL Concepts Used

\- CREATE DATABASE \& TABLE

\- PRIMARY KEYS

\- JOINS (INNER JOIN, LEFT JOIN)

\- GROUP BY \& HAVING

\- Aggregate functions (SUM, COUNT, AVG)

\- Date functions (DATE\_FORMAT)

\- Filtering \& sorting

\- Subqueries and analytical queries



---



\## 📊 Analysis \& Queries Performed



\### Basic Analysis

\- List unique customer cities

\- Retrieve products by category

\- Filter high-value orders



\### Intermediate Analysis

\- Total amount spent by each customer

\- Most ordered product by quantity

\- Revenue generated per city

\- Customers with more than 2 orders

\- Monthly sales for January 2024



\### Advanced Analysis

\- Highest revenue-generating product category

\- Customers who never placed orders

\- Products that were never ordered

\- Month-wise revenue trend



---



\## 📈 Sample Insights

\- Identified top-performing product categories

\- Tracked monthly revenue trends

\- Found inactive customers and unsold products

\- Analyzed customer spending behavior



---



\## 📁 Project Structure

customer-purchase-analysis-sql/

│

├── customers.csv

├── products.csv

├── orders.csv

├── customer\_purchase\_analysis.sql

└── README.md





---



\## 🚀 How to Run This Project

1\. Create the database using the SQL script

2\. Load CSV files using `LOAD DATA LOCAL INFILE`

3\. Run analysis queries from the `.sql` file

4\. Explore insights using SELECT statements



---



\## 🎯 Learning Outcome

This project strengthened my understanding of:

\- Relational databases

\- SQL joins and aggregations

\- Real-world data analysis scenarios

\- Writing clean, readable SQL queries



---



\## 👤 Author

Amrita Singh  

Aspiring Data Analyst | SQL | Data Analytics



