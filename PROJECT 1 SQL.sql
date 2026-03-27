-- SQL RETAIL SALES ANALYSIS
create database sql_project_p2;

-- create table
DROP TABLE IF EXISTS store_sales;
create table store_sales
(
transactions_id	int primary key,
sale_date date,	
sale_time time,	
customer_id int,
gender	varchar(15),
age	int,
category varchar(15),	
quantiy int,	
price_per_unit float,	
cogs float,	
total_sale float
);

select * from store_sales
limit 10

select count(*)
from store_sales
-- Data cleaning
select * from store_sales
where transactions_id is null

select * from store_sales
where transactions_id is null
or
sale_date is null
or
sale_time is null
or
gender is null
or
category is null
or
quantiy is null
or
cogs is null
or
total_sale is null;
--
Delete from store_sales
where
 transactions_id is null
or
sale_date is null
or
sale_time is null
or
gender is null
or
category is null
or
quantiy is null
or
cogs is null
or
total_sale is null;

-- data exploration
-- how many sales we have ?
SELECT COUNT(*) as total_sale from store_sales

-- how many unique customers we have ?
SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_SALE FROM STORE_SALES

-- 
SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_SALE FROM STORE_SALES


SELECT COUNT(DISTINCT CATEGORY) AS TOTAL_SALE FROM STORE_SALES


--- Data Analysis  and Business Key Problems and Answers

Q1. Write a SQL query to retrive all colums for sales made on "2022-11-05"

SELECT *
FROM STORE_SALES
WHERE SALE_DATE = '2022-11-05';

Q2. Write a sql query to retrive all transaction where the category is'clothing' and the quantity sold is more than 10 in the month of nov-2022.

select *
FROM STORE_SALES
WHERE
CATEGORY ='CLOTHING
AND
TO_CHAR(SALE_DATE,'YYYY-MM')= '2022-11'
AND
QUANTITY>=4

Q3. WRITE A SQL QUERY TO CALCULATE THE TOTAL SALES(TOTAL_SALE) FOR EACH CATEGORY.
SELECT CATEGORY,
SUM(TOTAL_SALE) AS NET_SALE
FROM STORE_SALES
GROUP BY 1;

--Q4.  WRITE A SQL QUERY TO FIND THE AVERAGE AGE OF CUSTOMERS WHO PURCHASED
ITEAMS FROM THE BEAUTY CATEGORY.

SELECT
ROUND(AVG(AGE),2) AS AVG_AGE
FROM STORE_SALES
WHERE CATEGORY= 'BEAUTY'

-- Q5. WRITE A SQL QUERY TO FIND ALL TRANSACTIONS WHERE THE TOTAL_SALE IS GREATER 
THAN 1000.

SELECT* FROM STORE_SALES
WHERE TOTAL_SALE > 1000

--Q6. WRITE A SQL QUERY TO FIND THE TOTAL NUMBER OF TRANSACTIONS (TRANSACTION_ID)
MADE BY EACH GENDER IN EACH CATEGORY.

SELECT CATEGORY,
        GENDER,
		COUNT(*) AS TOTAL_TRANS
		FROM STORE_SALES
		GROUP BY 
		CATEGORY,
		GENDER
		ORDER BY 1
		
-- Q7. Write a sql query to calculate the average sale for each month. find out
best selling month in each year.
SELECT
YEAR,
MONTH,
AVG_SALE
 FROM
(
SELECT
EXTRACT (YEAR FROM SALE_DATE) AS YEAR,
EXTRACT (MONTH FROM SALE_DATE)AS MONTH,
AVG(TOTAL_SALE) AS AVG_SALE,
RANK() OVER (PARTITION BY EXTRACT(YEAR FROM SALE_DATE)ORDER BY AVG(TOTAL_SALE)DESC)
FROM STORE_SALES
GROUP BY 1,2
) AS T1
WHERE RANK = 1

-- Q8. WRITE A SQL QUERY TO FIND THE TOP 5 CUSTOMERS BASED ON THE HIGHEST TOTAL SALES.
SELECT * FROM STORE_SALES

SELECT CUSTOMER_ID,
SUM(TOTAL_SALE) AS TOTAL_SALES
FROM STORE_SALES
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5

-- Q9 . WRITE A SQL QUERY TO FIND THE NUMBER OF UNIQUE CUSTOMERS WHO PURCHASED 
ITEMS FOR EACH CATEGORY.

SELECT 
CATEGORY,
COUNT(DISTINCT CUSTOMER_ID) AS CNT_UNIQUE_CS
FROM STORE_SALES
GROUP BY CATEGORY

--Q10.  WRITE A SQL QUERY TO CREATE EACH SHIFT AND NUMBER OF ORDERS.
WITH HOURLY_SALE
AS
(
SELECT *,
CASE
WHEN EXTRACT (HOUR FROM SALE_TIME) < 12 THEN 'MORNING'
WHEN EXTRACT (HOUR FROM SALE_TIME) BETWEEN 12 AND 17 THEN 'AFTERNOON'
ELSE 'EVENING'
END AS SHIFT
FROM STORE_SALES
)
SELECT
SHIFT,
COUNT(*) AS TOTAL_ORDERS
FROM HOURLY_SALE
GROUP BY SHIFT

-- END OF PROJECT






