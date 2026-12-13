# Library Management System – SQL Project

## Project Overview

This project focuses on analyzing a Library Management System database using **PostgreSQL**. It contains three relational tables — Books, Customers, and Orders — to manage book details, customer information, and order transactions.

The project includes basic and advanced SQL queries to retrieve meaningful insights related to book inventory, customer activity, sales, revenue, and ordering patterns.

## Objectives

- Understand and work with relational database tables.
- Perform data retrieval and filtering using SQL.
- Analyze customer orders and purchasing behaviour.
- Calculate total book stock and sales revenue.
- Identify popular books, genres, and authors.
- Practice SQL joins, subqueries, aggregate functions, and grouping.

## Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **Environment:** PostgreSQL-compatible SQL editor

## Database Structure

The project contains three tables:

### 1. Books

Stores information about books available in the library.

| Column | Description |
|---|---|
| Book_ID | Unique book identifier |
| Title | Book title |
| Author | Book author |
| Genre | Book category |
| Published_Year | Year of publication |
| Price | Price of the book |
| Stock | Available stock |

### 2. Customers

Stores customer information.

| Column | Description |
|---|---|
| Customer_ID | Unique customer identifier |
| Name | Customer name |
| Email | Customer email address |
| Phone | Customer contact number |
| City | Customer city |
| Country | Customer country |

### 3. Orders

Stores book order and transaction details.

| Column | Description |
|---|---|
| Order_ID | Unique order identifier |
| Customer_ID | Reference to the Customers table |
| Book_ID | Reference to the Books table |
| Order_Date | Date of the order |
| Quantity | Number of books ordered |
| Total_Amount | Total order amount |

### Database Relationships

- One customer can place multiple orders.
- One book can appear in multiple orders.
- The Orders table connects the Books and Customers tables through foreign keys.

## SQL Concepts Covered

### Basic SQL Queries

- SELECT statements
- WHERE conditions
- ORDER BY
- LIMIT
- IN operator
- Date filtering using EXTRACT()
- Aggregate functions: SUM(), AVG(), COUNT()
- DISTINCT values

### Intermediate SQL Queries

- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- Filtering and sorting records
- Revenue and inventory calculations

### Advanced SQL Queries

- Subqueries
- Aggregate analysis using multiple tables
- Customer purchase analysis
- Book popularity analysis
- COALESCE() for handling NULL values
- Multi-table joins
- Inventory analysis after orders

## Business Questions & Analysis

The project answers the following questions:

### Basic Analysis

1. Retrieve all books belonging to the Fiction genre.
2. Find books published after 1950.
3. List customers from Canada and Denmark.
4. Retrieve orders placed in November 2023.
5. Calculate the total stock of available books.
6. Find the most expensive book.
7. Identify customers who ordered more than one quantity of a book.
8. Retrieve orders with a total amount exceeding $20.
9. Find the number of books available in each genre.
10. Identify books with the lowest stock.
11. Calculate the total revenue generated from all orders.

### Advanced Analysis

12. Calculate the total number of books sold for each genre.
13. Find the average price of books in the Fantasy genre.
14. Identify customers who have placed at least two orders.
15. Find the most frequently ordered book.
16. Retrieve the top three most expensive books in the Fantasy genre.
17. Calculate the total quantity of books sold by each author.
18. Identify cities associated with customers whose orders meet a specified spending condition.
19. Find customers who have spent the most on orders.
20. Calculate the remaining book stock after fulfilling orders.

## Key Learning Outcomes

Through this project, I practised:

- Creating relational tables with primary and foreign keys.
- Writing SQL queries to retrieve and filter data.
- Combining multiple tables using JOIN operations.
- Applying aggregate functions to summarize business data.
- Using subqueries to solve analytical problems.
- Analyzing customer purchasing behaviour.
- Calculating sales, revenue, and remaining inventory.
- Solving practical business questions using SQL.

## How to Run This Project

1. Install PostgreSQL on your system.
2. Create a new database for the Library Management System.
3. Open the provided SQL file in pgAdmin or another PostgreSQL-compatible editor.
4. Execute the table creation statements.
5. Import the Books, Customers, and Orders datasets into their respective tables.
6. Execute the SQL queries to explore the analysis.

**Note:** Update the CSV file paths in the COPY statements according to your local system before importing the datasets.

## Project Files

```text
Library-Management-SQL-Project/
│
├── README.md
├── Library Management Project.sql
│
└── data/
    ├── Books.csv
    ├── Customers.csv
    └── Orders.csv
```

## Conclusion

This project helped me strengthen my practical SQL skills by working with a relational database and solving business-oriented analytical questions. It provided hands-on practice with PostgreSQL, data retrieval, joins, aggregations, subqueries, and inventory and sales analysis.

**Skills Demonstrated:** PostgreSQL | SQL | Data Analysis | Joins | Subqueries | Aggregate Functions | Data Retrieval | Business Analysis
