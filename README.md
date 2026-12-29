# Retail Sales Analytics using SQL Server

## Project Overview

This project focuses on solving real-world business problems using Microsoft SQL Server (SSMS).

The objective is to understand how different SQL concepts are used in practical business scenarios rather than simply learning their syntax.

A simulated retail business dataset is used to perform customer analysis, product analysis, employee performance analysis, sales reporting, and inventory analysis.

## Tech Stack

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL

## SQL Concepts Covered

| SQL Concept | Practical Application |
|---|---|
| Subqueries | Comparing individual performance against overall averages |
| CTEs | Breaking complex analytical queries into manageable steps |
| Views | Creating reusable reports for business teams |
| SELECT INTO (CTAS equivalent) | Creating physical tables from query results |
| Temporary Tables | Storing intermediate results for multi-step analysis |
| Joins | Combining data across multiple business entities |
| Aggregate Functions | Calculating revenue, spending, averages and counts |
| Window Functions | Ranking and comparing business performance |

## Database Schema

The project uses six relational tables:

1. **Customers** – Customer information and registration details.
2. **Employees** – Employee information, reporting managers, salaries and store assignments.
3. **Products** – Product details, categories, pricing and stock quantities.
4. **Stores** – Store locations and geographical information.
5. **Orders** – Customer transactions, order dates and order statuses.
6. **OrderDetails** – Individual products purchased in each order, including quantities and unit prices.

## Business Scenarios

The following business requirements are used to practise SQL querying.

### 1. Customer and Sales Analysis

- Identify customers whose total spending exceeds the average customer spending.
- Identify products generating revenue above their category average.
- Find employees earning more than their respective store's average salary.
- Identify repeat customers with more than two completed orders.

### 2. Business Reporting

- Generate monthly sales reports.
- Compare store revenue against overall average store revenue.
- Analyse employee revenue contribution and rankings.
- Segment customers based on their spending.

### 3. Data Preparation and Reusable Reporting

- Create a management dashboard dataset containing customer spending information.
- Generate monthly sales snapshots for individual stores.
- Create reusable employee reporting objects.
- Create reusable product category reports.

### 4. Advanced Analytical Assignments

- Investigate high-value customers.
- Analyse high-performing stores.
- Identify products that have never been sold.
- Compare employee revenue against manager revenue.

## Repository Structure

```text
retail-sales-analytics-sql/
│
├── README.md
├── dataset/
│   └── 01_create_retail_database.sql
├── queries/
│   ├── 01_customer_analysis.sql
│   ├── 02_product_analysis.sql
│   ├── 03_employee_analysis.sql
│   ├── 04_sales_reporting.sql
│   └── 05_advanced_analysis.sql
└── screenshots/
    └── query_results/
```

## How to Run the Project

1. Clone or download this repository.
2. Open SQL Server Management Studio.
3. Execute the SQL script inside the `dataset` folder.
4. Verify that all six tables have been created successfully.
5. Open the query files and execute the business scenarios.
6. Review the output and validate the results.

## Project Objective

The primary objective is to develop practical SQL problem-solving skills and understand when to use different SQL constructs depending on the business requirement.

This is an evolving hands-on learning project. Queries and analytical scenarios will be added and improved as the project progresses.

---

**Author:** [Manjunath]

**Tool:** Microsoft SQL Server Management Studio (SSMS)
