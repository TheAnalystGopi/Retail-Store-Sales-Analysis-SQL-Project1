
-- sql retail sales project 1

create table retail_sales 
( transactions_id INT PRIMARY KEY	,
sale_date DATE,
sale_time TIME , 
customer_id INT ,
gender VARCHAR(50),
age INT , 
category VARCHAR(50) ,
quantiy	INT , 
price_per_unit FLOAT ,
cogs FLOAT , 
total_sale FLOAT
);

SELECT * FROM retail_sales;

ALTER TABLE retail_sales
RENAME quantiy TO quantity;

SELECT * FROM retail_sales
WHERE transactions_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantity IS NULL 
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;


-- How many sales we have
SELECT COUNT(*) FROM retail_sales;

-- How many unique customers we have
SELECT COUNT(DISTINCT customer_id) FROM retail_sales;

-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05

SELECT * FROM retail_sales 
WHERE sale_date = DATE('2022-11-05');


-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
SELECT * FROM retail_sales
WHERE category = 'Clothing' AND quantity > 10 AND sale_date BETWEEN DATE('2022-11-01') AND DATE('2022-11-30');


-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT category, SUM(total_sale) FROM retail_sales
GROUP BY 1;


-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT ROUND(AVG(age),2) FROM retail_sales
WHERE category = 'Beauty';


-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT * FROM retail_sales
WHERE total_sale > 1000;


-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT
    gender,
    category,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY
    gender,
    category;


-- Second method
SELECT
    category,
    COUNT(CASE WHEN gender = 'Male' THEN transactions_id END) AS male,
    COUNT(CASE WHEN gender = 'Female' THEN transactions_id END) AS female
FROM retail_sales
GROUP BY category
ORDER BY category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

SELECT * FROM retail_sales;

SELECT EXTRACT(YEAR FROM sale_date), EXTRACT(MONTH FROM sale_date)as month,  AVG(total_sale)
FROM retail_sales
GROUP BY 1,2
ORDER BY 1,3 Desc;


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT customer_id, SUM(total_sale) as total_sale  FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;


-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT category, COUNT(DISTINCT customer_id) 
FROM retail_sales
GROUP BY 1;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

SELECT 
CASE
WHEN EXTRACT(HOUR FROM sale_time)<=12 THEN  'Morning'
WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN  'Afternoon'
WHEN EXTRACT(HOUR FROM sale_time)>17 THEN  'Evening' END as shift_time, COUNT(transactions_id)
FROM retail_sales
GROUP BY 1;

SELECT * FROM retail_sales;


