DROP TABLE IF EXISTS retail_sales;
create table retail_sales(
transactions_id	INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id	INT,
gender VARCHAR(20),
age	INT null,
category VARCHAR(100),
quantiy	INT null,
price_per_unit FLOAT null,	
cogs FLOAT null,
total_sale FLOAT null
);
select count(*) from retail_sales;

SELECT transactions_id, COUNT(*)
FROM retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;

SELECT *
FROM retail_sales
WHERE age IS NULL;

SELECT *
FROM retail_sales
WHERE sale_time IS NULL
 or
 customer_id IS NULL
 or
 transactions_id IS NULL
 or
 sale_date IS NULL
 or
 gender IS NULL
 or
 age IS NULL
 or
 category IS NULL
 or
 quantiy IS NULL
 or
 price_per_unit IS NULL
 or
 cogs IS NULL
 or
 total_sale IS NULL;
 
 -- data exploration data cleaning
 -- 1. how many total sales we have?
 select count(*) as total_sales from retail_sales;
 -- 2. how many unique customer we sales?
 select count(DISTINCT customer_id) as customer from retail_sales;
 -- 3. how many category we have?
 select count(distinct category ) from retail_sales;
 -- Data analyst and Business key problem & answer
 -- 1. write SQL query to retrive all columns for sales made on '2022-11-05'
 select * from retail_sales
 where sale_date = '2022-11-05';
 -- 2. write sql query to retrieve all transaction where category ='clothing', quantity sold more than 10 and month 'nov-22'
 select *
from retail_sales
where category='Clothing'
and quantiy >=4
and 
date_format(sale_date,'%Y-%m') ='2022-11';
-- 3 write sql  query  to calculte total sales for each category
select category, sum(total_sale)
from retail_sales
group by category;

-- 4 write query to calculate avg age of customer who purchase item from 'beauty'
select category, round(avg(age),2)
from retail_sales
where category ='Beauty'
group by category;

-- 5 write query to find all transaction where transaction more than 1000
select *
from retail_sales
where total_sale>= 1000;

-- 6 to find all transaction made by each gender and each category
select  category, gender,count(*) from retail_sales
group by category, gender
order by category;

-- 7 calculate avg sales for each month. find out best selling month in each year
with cte1 as
(
select year(sale_date) as year,
month(sale_date) as month,
avg(total_sale) as avg_sales,
rank() over (partition by year(sale_date) order by avg(total_sale) desc) as rnk
from retail_sales
group by 1,2
)
select* from cte1
where r=1;

-- 8 top 5 customer best on total sales
select customer_id, sum(total_sale) as total_sale from retail_sales
group by customer_id
order by total_sale desc
limit 5;

-- 9. unique customer who purchases itemm from each category
select count(distinct(customer_id)),category, sum(total_sale) as total_sale
from retail_sales
group by  category
order by category

-- 10 write query to create each shift and number of orders

with hourly_sales
 as(
select *,
  case 
     when hour(sale_time) < 12 then 'Morning'
     when hour(sale_time) between 12 and 17 then 'Afternoon'
     else 'Evening'
  end as shift
from retail_sales 
) 
select shift, count( * ) from hourly_sales
group by shift;
-- end the project-- 