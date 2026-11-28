# 🍕 Pizza Sales Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing pizza sales data using SQL to identify
sales performance, customer ordering patterns, popular pizza categories,
and revenue trends.

The objective is to extract meaningful business insights from pizza
sales data using SQL queries and support data-driven business decisions.

## 🎯 Project Objectives

-   Calculate total revenue generated from pizza sales.
-   Identify the highest-priced pizza.
-   Find the most commonly ordered pizza size.
-   Identify the top 5 most ordered pizza types.
-   Analyze the total quantity ordered by pizza category.
-   Understand order distribution by hour of the day.
-   Calculate the average number of pizzas ordered per day.
-   Identify the top 3 pizza types based on revenue.
-   Calculate the percentage contribution of each pizza category to
    total revenue.
-   Analyze cumulative revenue over time.
-   Identify the top revenue-generating pizzas within each category.

## 🛠️ Tools & Technologies

-   **SQL Server (T-SQL)** -- Data analysis and querying.
-   **CSV Files** -- Dataset storage.
-   **SQL Joins** -- Combining multiple tables.
-   **Aggregate Functions** -- `SUM()`, `COUNT()`, `AVG()`.
-   **Window Functions** -- `RANK()` and `SUM() OVER()`.
-   **Date Functions** -- `DATEPART()`.
-   **Subqueries** -- Performing complex analysis.

## 📂 Dataset Description

The project contains four datasets:

  Dataset               Description
  --------------------- ---------------------------------------------
  `orders.csv`          Order ID, date, and time
  `order_details.csv`   Order details, pizza ID, and quantity
  `pizzas.csv`          Pizza ID, type, size, and price
  `pizza_types.csv`     Pizza type, name, category, and ingredients

## 📊 Key Business Insights

The following findings are taken from the project report:

  Analysis                                    Result
  -------------------------------- -----------------
  Total Sales Revenue                      33,766.85
  Highest-Priced Pizza               The Greek Pizza
  Highest Pizza Price                          35.95
  Most Common Pizza Size                   Large (L)
  Large Pizza Order Count                        775
  Average Pizzas Ordered Per Day                 136

### 1. Pizza Category Analysis

  Category     Quantity Ordered
  ---------- ------------------
  Classic                   595
  Supreme                   522
  Veggie                    483
  Chicken                   441

### 2. Top 5 Most Ordered Pizza Types

  Pizza Name                    Quantity
  --------------------------- ----------
  The Pepperoni Pizza                116
  The Thai Chicken Pizza              96
  The Classic Deluxe Pizza            94
  The Sicilian Pizza                  94
  The Italian Supreme Pizza           94

### 3. Revenue Contribution by Category

  Category      Revenue   Contribution
  ---------- ---------- --------------
  Supreme      9,007.20         26.67%
  Classic      8,778.50         26.00%
  Veggie       8,134.40         24.09%
  Chicken      7,846.75         23.24%

## 💡 Key Learnings

Through this project, I gained practical experience in:

-   Writing SQL queries for business analysis.
-   Performing `INNER JOIN` operations across multiple tables.
-   Using `GROUP BY` and `ORDER BY` for data aggregation.
-   Applying aggregate functions to calculate business KPIs.
-   Working with subqueries and window functions.
-   Analyzing sales trends and customer ordering patterns.
-   Converting raw sales data into meaningful business insights.

## 📁 Project Structure

``` text
Pizza-Sales-Analysis-SQL-Project/
│
├── README.md
├── pizzahut.sql
├── Dataset/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
└── Pizza-Sales-Report.pdf
```

## 👩‍💻 Author

**Sarita Thakur**

Aspiring Data Analyst \| SQL \| Advanced Excel \| Python \| Power BI

## ⭐ Conclusion

This SQL project demonstrates how relational sales data can be analyzed
to identify important business KPIs, understand customer preferences,
evaluate pizza category performance, and discover revenue trends.

The project strengthened my SQL querying and analytical skills and
provided practical experience in solving real-world business problems
using data.

## Author
**Sarita Tanwar**

[LinkedIn](https://www.linkedin.com/in/saritatanwar/) | [GitHub](https://github.com/sarita-tanwar) | [Portfolio](https://lovable.dev/projects/ece6d134-74ae-4140-a175-b375e020923b?preview-path=%2F%23projects)
