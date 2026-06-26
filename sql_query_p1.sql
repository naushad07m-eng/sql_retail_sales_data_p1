create table retail_sales(
             
transaction_id int primary key,
sale_date date,
sale_time time,
customer_id int,
gender varchar(50),
age smallint,
category varchar(50),
quantity int,
price_per_unit float,
cogs float,
total_sale float                     
);

select * from retail_sales;

select count(*) from retail_sales;

-----DATA CLEANING
select * from retail_sales
where transaction_id is null;

select * from retail_sales
where 
     transaction_id is null 
	 or sale_date is null
	 or sale_time is null
	 or gender is null
	 or category is null
	 or quantity is null
	 or cogs is null 
	 or total_sale is null ;


delete from retail_sales
where 
     transaction_id is null 
	 or sale_date is null
	 or sale_time is null
	 or gender is null
	 or category is null
	 or quantity is null
	 or cogs is null 
	 or total_sale is null ;


--------- DATA EXPLORATION

---how many sales we have ?
select count(*) as total_sales from retail_sales ;

---how many customer we have?
select count(customer_id) as total_customer from retail_sales;

---how many uniqe customer we have?
select count(distinct customer_id) as total_customer from retail_sales;

---how many uniqe customer we have?
select count(distinct category) as total_customer from retail_sales;

select distinct category from retail_sales ;

----------------- DATA ANALYSIS & KEY PROBLEMS AND ANSWERS ---------------------------
-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing'and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from retail_sales
where sale_date = '2022-11-05';

select count(*) from retail_sales
where sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing'and the quantity sold is more than 10 in the month of Nov-2022
select * from retail_sales
where 
     category = 'Clothing'
	 and
	 quantity >= 4
	 and
	 to_char(sale_date,'YYYY-MM') = '2022-11' ;
	 
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category,sum(total_sale) as cat_total_sale from retail_sales
group by category;

select category,sum(total_sale) as cat_total_sale, count(*) as total_orders from retail_sales
group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select category,avg(age) as category_avgage from retail_sales
where category = 'Beauty' 
group by category;

select 
     category,round(avg(age),2) as category_avgage
	 from retail_sales
where 
     category = 'Beauty' 
group by
     category;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales 
where total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT
     category,gender, count(*) as total_trans 
FROM retail_sales
GROUP BY 
       category,gender;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
      EXTRACT(year FROM sale_date) as year,
	  EXTRACT(month FROM sale_date) as month, 
	  AVG(total_sale) as avg_sale,
	  RANK() OVER(PARTITION BY EXTRACT(year FROM sale_date)  ORDER BY AVG(total_sale) desc)
FROM retail_sales
GROUP BY 1,2
-- ORDER BY 1,2,3 desc;
     
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT customer_id,
      SUM(total_sale) 
	  as highest_sale 
FROM retail_sales
GROUP BY customer_id
ORDER BY 2 desc
limit 5

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT 
      category,
	  COUNT(distinct customer_id) as count_uniqe_customer
FROM retail_sales
GROUP BY category

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH shift_wise_sale
AS(
SELECT*,
    CASE 
	    WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
		WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
		ELSE 'Evening'
    END AS shift
FROM retail_sales
)
SELECT
      shift,
	  COUNT(*) AS total_orders
FROM shift_wise_sale
GROUP BY shift

select * from retail_sales;


                      -------------------END PROJECT ----------------------
