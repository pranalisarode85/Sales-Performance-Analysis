create database sales_project;

use sales_project

CREATE TABLE sales_data (
    order_id VARCHAR(50),
    order_date DATE,
    order_time TIME,
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    region VARCHAR(50),
    category VARCHAR(50),
    product_name VARCHAR(200),
    quantity INT,
    sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    discount DECIMAL(5,2),
    returned VARCHAR(10),
    sales_rep VARCHAR(100)
);

select * from sales_data;


#Total Sales per Region

SELECT region,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY region;


#Top 5 products
SELECT product_name,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

#Monthly Revenue

SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       SUM(sales) AS revenue
FROM sales_data
GROUP BY month
ORDER BY month;


#Repeat Customer

SELECT customer_name,
       COUNT(*) AS total_orders
FROM sales_data
GROUP BY customer_name
HAVING COUNT(*) > 1;







