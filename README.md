# 🛒 Retail Sales Analysis | MySQL Project

## 📌 Project Overview

This project focuses on analyzing retail sales data using **MySQL** to identify sales trends, customer purchasing behavior, product category performance, and business insights.

The project includes data exploration, data cleaning, SQL analysis, and solving real-world business questions using SQL queries.

## 🎯 Project Objectives

- Analyze overall retail sales performance.
- Identify top-performing product categories.
- Understand customer purchasing behavior.
- Analyze monthly sales trends.
- Identify top 5 customers based on total sales.
- Analyze gender-wise purchasing patterns.
- Understand order distribution across different time shifts.

## 🛠️ Tools & Technologies

- MySQL
- SQL
- MySQL Workbench

### SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY, HAVING
- Aggregate Functions (SUM, AVG, COUNT)
- DISTINCT
- CASE WHEN
- Common Table Expressions (CTE)
- Window Functions
- RANK()
- Date and Time Functions

---

## 📂 Dataset Description

The dataset contains retail transaction information with the following columns:

| Column | Description |
|---|---|
| transactions_id | Unique transaction ID |
| sale_date | Date of sale |
| sale_time | Time of sale |
| customer_id | Customer ID |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantiy | Quantity purchased |
| price_per_unit | Price per unit |
| cogs | Cost of goods sold |
| total_sale | Total sales amount |

---

# 🔍 SQL Analysis & Business Questions

## 1. Data Exploration & Cleaning

**Create Retail Sales Table**

```sql
DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(20),
    age INT NULL,
    category VARCHAR(100),
    quantiy INT NULL,
    price_per_unit FLOAT NULL,
    cogs FLOAT NULL,
    total_sale FLOAT NULL
);
```

**Check Total Records**

```sql
SELECT COUNT(*)
FROM retail_sales;
```

**Identify Duplicate Transactions**

```sql
SELECT transactions_id, COUNT(*)
FROM retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;
```

**Check Missing Age Values**

```sql
SELECT *
FROM retail_sales
WHERE age IS NULL;
```

**Identify Missing Values Across Columns**

```sql
SELECT *
FROM retail_sales
WHERE sale_time IS NULL
OR customer_id IS NULL
OR transactions_id IS NULL
OR sale_date IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;
```

## 2. Basic Data Exploration

**Total Number of Sales**

```sql
SELECT COUNT(*) AS total_sales
FROM retail_sales;
```

**Number of Unique Customers**

```sql
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;
```

**Number of Unique Product Categories**

```sql
SELECT COUNT(DISTINCT category) AS total_categories
FROM retail_sales;
```

---

## 3. Business Questions & SQL Queries

### Q1. Retrieve all transactions made on 5 November 2022.

```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### Q2. Find clothing transactions where quantity is greater than 4 during November 2022.

```sql
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND quantiy > 4
AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11';
```

### Q3. Calculate total sales for each product category.

```sql
SELECT
    category,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY category;
```

### Q4. Find the average age of customers purchasing Beauty products.

```sql
SELECT
    category,
    ROUND(AVG(age), 2) AS average_age
FROM retail_sales
WHERE category = 'Beauty'
GROUP BY category;
```

### Q5. Find all transactions where total sales are greater than or equal to 1,000.

```sql
SELECT *
FROM retail_sales
WHERE total_sale >= 1000;
```

### Q6. Find the number of transactions made by each gender in each category.

```sql
SELECT
    category,
    gender,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;
```

### Q7. Calculate average monthly sales and identify the best-selling month in each year.

```sql
WITH cte1 AS (
    SELECT
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS avg_sales,
        RANK() OVER (
            PARTITION BY YEAR(sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rnk
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
)
SELECT *
FROM cte1
WHERE rnk = 1;
```

**SQL Concepts:** CTE, RANK(), PARTITION BY, AVG(), YEAR(), MONTH().

### Q8. Identify the top 5 customers based on total sales.

```sql
SELECT
    customer_id,
    SUM(total_sale) AS total_sale
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sale DESC
LIMIT 5;
```

### Q9. Find the number of unique customers and total sales for each category.

```sql
SELECT
    COUNT(DISTINCT customer_id) AS unique_customers,
    category,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY category;
```

### Q10. Categorize orders into Morning, Afternoon, and Evening shifts and calculate the number of orders in each shift.

```sql
WITH hourly_sales AS (
    SELECT *,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sales
GROUP BY shift;
```

**SQL Concepts:** CTE, CASE WHEN, HOUR(), GROUP BY.

---

## 📊 Key Analysis Areas

The project explores the following business areas:

1. Overall retail sales performance.
2. Category-wise sales analysis.
3. Customer demographics.
4. Gender-wise purchasing behavior.
5. Monthly sales trends.
6. Top customer identification.
7. Customer segmentation by product category.
8. Time-based order distribution.

## 💡 Skills Demonstrated

- SQL Query Writing
- Data Exploration
- Data Cleaning & Validation
- Exploratory Data Analysis (EDA)
- Business Problem Solving
- Customer Analysis
- Sales Trend Analysis
- Data Aggregation
- Advanced SQL

## 📝 Conclusion

This project demonstrates the practical application of SQL in retail sales analysis. By working with transaction-level data and solving real-world business questions, I developed practical experience in data exploration, data quality checks, analytical queries, and business insight generation.

The project strengthened my ability to use SQL to transform raw retail data into meaningful business information.

---

## 👩‍💻 Author

**Jivika Devraj Jadhav**

Aspiring Data Analyst | SQL | Excel | Power BI | Python

**Project:** Retail Sales Analysis using MySQL
