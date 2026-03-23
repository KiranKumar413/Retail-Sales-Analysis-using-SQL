CREATE DATABASE retail_project;

use retail_project;

CREATE TABLE retail_sales (
    transaction_id INT,
    date DATETIME,
    customer_id VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    product_category VARCHAR(50),
    quantity INT,
    price_per_unit FLOAT,
    total_amount FLOAT
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.1/Uploads/retail_sales.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@transaction_id, @date, @customer_id, @gender, @age, @product_category, @quantity, @price_per_unit, @total_amount)
SET
transaction_id = @transaction_id,
date = STR_TO_DATE(@date, '%d-%m-%Y'),
customer_id = @customer_id,
gender = @gender,
age = @age,
product_category = @product_category,
quantity = @quantity,
price_per_unit = @price_per_unit,
total_amount = @total_amount;

select * from retail_sales limit 10;

SELECT COUNT(*), SUM(total_amount) FROM retail_sales;

select sum(total_amount) as total_revenue       -- total revenue
from retail_sales;


select product_category,sum(total_amount) as revenue      	-- revenue by product category
from retail_sales
group by product_category
order by revenue desc;


SELECT customer_id,SUM(total_amount) AS total_spent			-- top 5 customers
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;


SELECT YEAR(date) AS year,MONTH(date) AS month,					-- Monthly sales trend
		SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY year, month
ORDER BY year, month;
