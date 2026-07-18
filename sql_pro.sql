SELECT * FROM milandb1.sql_pro
-- LIMIT 10;
;
SELECT
 COUNT(*) FROM sql_pro;

-- DATA Cleaning
 
SELECT *FROM sql_pro
WHERE transactions_id IS NULL;

SELECT *FROM sql_pro
WHERE sale_date IS NULL;


SELECT *FROM sql_pro
WHERE sale_time IS NULL;


SELECT *FROM sql_pro
WHERE transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR
gender IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
cogs IS NULL
OR
age IS NULL
OR
total_sale IS NULL;

-- How many sales we have? 

SELECT count(*) as total_sale FROM sql_pro
;

-- Data Analysis & business Key Problems & Ansawers 

-- Q.1 Write a sql query to retrieve all columns for sales mode on '2022-11-05

SELECT *
 FROM sql_pro
WHERE sale_date = '2022-11-05';

--  Q.2 Write a sql query to retrieve all transaction wher tha category is 'clothing' and the quantity sold is more than 10 in tha month of nov-2022

SELECT *
FROM sql_pro
WHERE category = 'Clothing'
  AND quantiy > 3
  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';


 
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT
category,
sum(total_sale) as total_sale,
COUNT(*) as total_orders
FROM sql_pro
group by 1;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.


SELECT 
round(AVG(age),2) AS average_age
FROM sql_pro
where category= 'Beauty';


-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT *
FROM sql_pro
WHERE total_sale > 1000;


-- Q.6 Write a SQL query to find the total number of transactions (transactions_id) made by each gender in each category.

SELECT 
category,
gender,
count(*) as total_transactions
FROM sql_pro
group by
category,
gender
ORDER BY 
category,
gender;


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out the best-selling month in each year.

SELECT 
year(sale_date) as year,
month(sale_date) as month,
round(AVG(total_sale),2) as average_sale,
sum(total_sale) as total_sale
FROM sql_pro
group by
year(sale_date), month(sale_date)
ORDER BY
year, total_sale DESC;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales.
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM sql_pro
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM sql_pro
GROUP BY category;

-- Q.10 Write a SQL query to create each shift and the number of orders:
SELECT
    CASE
        WHEN sale_time < '12:00:00' THEN 'Morning'
        WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift_name,
    COUNT(*) AS total_orders
FROM sql_pro
GROUP BY shift_name;