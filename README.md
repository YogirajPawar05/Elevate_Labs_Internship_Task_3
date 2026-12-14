# Task 3: SQL for Data Analysis

**Internship:** Elevate Labs – Data Analyst Internship  
**Project:** SQL for Data Analysis  
**Database:** E-Commerce Store  
**SQL Language:** PostgreSQL  
**Platform:** SQLParity SQL Playground  

---

## 1. Project Overview

The objective of this project was to use SQL to extract, manipulate, and analyze structured data from a relational database.

An E-Commerce Store sample database was used to perform data analysis through SQL queries. The project demonstrates essential SQL operations, table relationships, data aggregation, subqueries, views, and query optimization.

## 2. Objectives

- Retrieve and filter records using SQL queries.
- Sort and group data for analysis.
- Perform aggregate calculations.
- Combine multiple tables using SQL joins.
- Use subqueries to answer analytical questions.
- Handle NULL values in database records.
- Create views for reusable analysis.
- Understand indexing and query optimization.

## 3. Dataset Description

The project uses an E-Commerce Store sample database containing seven relational tables.

| Table | Description | Records |
|---|---|---:|
| categories | Product category information | 19 |
| products | Product details, prices, and stock | 74 |
| customers | Customer information | 600 |
| orders | Customer order details | 2,400 |
| order_items | Products included in orders | 5,279 |
| payments | Payment transactions | 2,369 |
| reviews | Product ratings and reviews | 1,171 |
| **Total** | **7 tables** | **11,912** |

## 4. SQL Concepts Implemented

The project covers the following SQL concepts:

| No. | SQL Concept | Purpose |
|---|---|---|
| 1 | SELECT | Retrieve data from database tables. |
| 2 | WHERE | Filter records based on conditions. |
| 3 | ORDER BY | Sort query results. |
| 4 | Aggregate Functions | Perform calculations using COUNT, SUM, AVG, MIN, and MAX. |
| 5 | GROUP BY | Group records for summarized analysis. |
| 6 | HAVING | Filter grouped results. |
| 7 | INNER JOIN | Retrieve matching records from multiple tables. |
| 8 | LEFT JOIN | Retrieve all records from the left table and matching records from the right table. |
| 9 | RIGHT JOIN | Retrieve all records from the right table and matching records from the left table. |
| 10 | Subqueries | Execute queries within other SQL queries. |
| 11 | NULL Handling | Identify and manage missing values. |
| 12 | Views | Create reusable virtual tables for analysis. |
| 13 | Indexes | Improve data retrieval efficiency and examine query execution plans. |

## 5. Business Analysis

SQL queries were used to explore the e-commerce database and answer practical business questions, including:

- Identifying products with prices above the average product price.
- Analyzing customer distribution across cities.
- Counting orders based on their status.
- Calculating average product prices by category.
- Identifying products based on total quantities sold.
- Analyzing product sales using order-item information.
- Exploring customer reviews and product ratings.
- Examining payment information and order trends.

These analyses demonstrate how SQL can help businesses understand products, customers, orders, and sales-related information.

**Calculation note:** Gross sales are calculated as quantity multiplied by unit price, before discounts. Payment amounts and gross order-item values represent different measures.

## 6. Views and Query Optimization

### Views
A SQL view was created to summarize product sales information by combining the products and order_items tables.

The view provides information such as:
- Product ID
- Product name
- Total units sold
- Gross sales value

### Indexing
An index was used to demonstrate how database indexing can support faster data retrieval.

The EXPLAIN command was used to inspect the query execution plan and understand how PostgreSQL processes queries.

## 7. Tools and Technologies

- **PostgreSQL:** SQL database language and query execution.
- **SQLParity SQL Playground:** Browser-based SQL environment.
- **GitHub:** Project versioning and submission.
- **E-Commerce Store Dataset:** Sample relational database used for analysis.

## 8. Project Structure

The repository is organized as follows:

```text
Elevate_Labs_Internship_Task_3/
│
├── Task_3_SQL_Queries_Complete.sql
│
├── Screenshots/
│   ├── 01_Select_Where_OrderBy.png
│   ├── 02_Aggregates_GroupBy_Having.png
│   ├── 03_Inner_Join.png
│   ├── 04_Left_Join.png
│   ├── 05_Right_Join.png
│   ├── 06_Subquery.png
│   ├── 07_View.png
│   └── 08_Index_Explain.png
│
└── README.md
```

## 9. Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries for data retrieval and analysis.
- Filtering, sorting, and grouping structured data.
- Using aggregate functions for analytical calculations.
- Understanding relationships between database tables.
- Applying different types of SQL joins.
- Writing subqueries for more advanced data retrieval.
- Creating views for reusable analysis.
- Understanding database indexes and query execution plans.
- Applying SQL to practical e-commerce business scenarios.

## 10. Conclusion

This project provided practical experience in using SQL for data analysis with a relational
