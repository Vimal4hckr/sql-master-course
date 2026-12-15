# Module 15: Real-World Projects

## Project 1: Student Management System
**Tables:** Students, Courses, Enrollments, Departments

**Questions:** Enrollment counts, students with several or no courses, course-wise performance.

## Project 2: Employee and HR Analytics
**Tables:** Employees, Departments, Attendance, Salaries

**Questions:** Headcount, salary bands, top earners, average tenure, attendance summaries.

## Project 3: Retail Sales Analysis
**Tables:** Customers, Products, Orders, OrderItems, Payments

**Questions:** Monthly revenue, best sellers, repeat customers, average order value, unpaid orders.

## Project 4: Banking Transactions
**Tables:** Customers, Accounts, Transactions, Branches

**Questions:** Totals, balances, large transactions, monthly activity, safe transfers.

## Project 5: Library Management
**Tables:** Members, Books, Authors, Loans, Categories

**Questions:** Books on loan, overdue loans, popular categories, members who never borrowed.

## What to Submit
- ER diagram or relationship description
- CREATE TABLE statements with keys and constraints
- INSERT statements with realistic records
- At least 20 meaningful queries
- A short note on findings and recommendations

## Example: Retail Sales Report
```sql
SELECT
    YEAR(o.order_date) AS sales_year,
    MONTH(o.order_date) AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM Orders AS o
JOIN OrderItems AS oi
    ON oi.order_id = o.id
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY sales_year, sales_month;
```

---

**Next:** [MCQ Questions](../16-SQL-MCQs/README.md)
