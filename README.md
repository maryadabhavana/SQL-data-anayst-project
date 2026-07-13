# SQL-data-anayst-project
decode labs DA project 3
# 📊 SQL Data Analysis Project

## Overview

This project is part of the **DecodeLabs Industrial Training Program – Project 3**. The objective is to use SQL queries to extract meaningful insights from a dataset by applying filtering, sorting, grouping, and aggregation techniques. :contentReference[oaicite:0]{index=0}

---

## Objectives

- Write SQL SELECT queries
- Filter data using WHERE
- Sort records using ORDER BY
- Group records using GROUP BY
- Perform aggregate calculations
- Generate business insights from the dataset

---

## Project Structure

```
SQL-Data-Analysis/
│
├── data/
│   ├── Dataset for Data Analytics.xlsx
│   └── dataset.db
│
├── sql/
│   ├── create_database.sql
│   ├── import_data.py
│   ├── basic_queries.sql
│   ├── aggregate_queries.sql
│   └── advanced_queries.sql
│
├── reports/
│   └── SQL_Report.md
│
├── requirements.txt
├── README.md
├── LICENSE
└── .gitignore
```

---

## Technologies Used

- SQL
- SQLite
- Python
- Pandas
- Jupyter Notebook

---

## SQL Concepts Covered

### Basic Queries

- SELECT
- DISTINCT
- LIMIT

### Filtering

- WHERE
- BETWEEN
- IN
- LIKE

### Sorting

- ORDER BY
- ASC
- DESC

### Grouping

- GROUP BY
- HAVING

### Aggregate Functions

- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

---

## Sample SQL Queries

### Display all records

```sql
SELECT * FROM orders;
```

### Count total records

```sql
SELECT COUNT(*) FROM orders;
```

### Average sales

```sql
SELECT AVG(Sales)
FROM orders;
```

### Total sales by category

```sql
SELECT Category,
SUM(Sales) AS TotalSales
FROM orders
GROUP BY Category;
```

### Top 10 highest sales

```sql
SELECT *
FROM orders
ORDER BY Sales DESC
LIMIT 10;
```

---

## Skills Demonstrated

- SQL Fundamentals
- Data Filtering
- Data Aggregation
- Business Intelligence
- Query Optimization
- Data Analysis

---

## Learning Outcomes

After completing this project, you will be able to:

- Query relational databases
- Extract useful insights
- Perform aggregations
- Analyze grouped data
- Build SQL reports

---

## Future Improvements

- Add JOIN queries
- Create SQL Views
- Use Window Functions
- Build Stored Procedures
- Connect SQL with Power BI

---

## Author

**Maryada Bhavana Reddy**

Aspiring Data Analyst

Python | SQL | Power BI | Excel | GitHub
