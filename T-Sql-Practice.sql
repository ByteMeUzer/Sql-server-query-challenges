

# SQL Practice Queries

This repository contains a collection of intermediate to advanced SQL Server (SSMS) queries performed on an `Employees` table.

## 📂 Query Index
1. **Database Objects**: Checking available tables.
2. **Departmental Salary Stats**: Grouping and filtering with `HAVING`.
3. **Filtering Contacts**: Pattern matching using `LIKE` and logical operators.
4. **Hiring Trends**: Date functions and aggregations.
5. **Window Function Lead**: Using `LEAD()` to compare rows.
6. **Top Earners CTE**: Ranking functions (`DENSE_RANK`).
7. **Above Average Salary**: `JOIN` with a CTE to compare individual vs. group averages.
8. **Employee Tenure Categorization**: `CASE` statements with date calculations.
9. **Duplicate Names**: Grouping to find anomalies.
10. **Department Categorization**: `CASE` statement for custom grouping.
11. **Running Total Salary**: Using `SUM() OVER()` for cumulative totals.

## 🛠️ Tech Stack
* Microsoft SQL Server (T-SQL)

/* ============================================================================
   PROJECT: Employee Database Analytics
   DESCRIPTION: Collection of intermediate to advanced T-SQL queries covering
                aggregations, window functions, CTEs, string manipulation,
                and date handling.
   DIALECT: Microsoft SQL Server (T-SQL)
   ============================================================================ */

-- ============================================================================
-- 1. DATABASE OBJECTS
-- View all tables currently available in the database.
-- ============================================================================
SELECT *
FROM INFORMATION_SCHEMA.TABLES;


-- ============================================================================
-- 2. DEPARTMENTAL SALARY STATS
-- Calculate Max, Min, and Avg salary by department.
-- Filter to only show departments where the average salary > 80,000.
-- ============================================================================
SELECT
    DEPARTMENT,
    MAX(SALARY) AS MAXSALARY,
    MIN(SALARY) AS MINSALARY,
    ROUND(AVG(SALARY), 2) AS AVGSALARY
FROM EMPLOYEES WITH(NOLOCK)
GROUP BY DEPARTMENT
HAVING AVG(SALARY) > 80000
ORDER BY AVGSALARY DESC;


-- ============================================================================
-- 3. FILTERING CONTACTS
-- Find employees with an '@example.com' email AND a job title containing
-- either 'Engineer' or 'Analyst'.
-- Note: Parentheses are used to ensure correct logical precedence (AND/OR).
-- ============================================================================
SELECT
    email,
    Job_title
FROM EMPLOYEES WITH(NOLOCK)
WHERE EMAIL LIKE '%EXAMPLE.COM'
  AND (
      JOB_TITLE LIKE '%ENGINEER%'
      OR JOB_TITLE LIKE '%ANALYST%'
  )
ORDER BY Job_title ASC;


-- ============================================================================
-- 4. HIRING TRENDS
-- Count employees hired per year, showing only years with more than 2 hires.
-- ============================================================================
SELECT
    YEAR(hire_date) AS Years,
    COUNT(empid) AS totalemp
FROM Employees WITH(NOLOCK)
GROUP BY YEAR(hire_date)
HAVING COUNT(empid) > 2
ORDER BY totalemp DESC;


-- ============================================================================
-- 5. WINDOW FUNCTION - LEAD
-- Format hire dates and find the next person's salary based on hire date
-- using the LEAD() window function.
-- ============================================================================
SELECT
    FORMAT(hire_date, 'dd-MMM-yyyy') AS Hire_date,
    fname,
    salary,
    LEAD(salary) OVER(ORDER BY hire_date DESC) AS next_person_salary
FROM Employees WITH(NOLOCK);


-- ============================================================================
-- 6. TOP EARNERS PER DEPARTMENT (CTE + DENSE_RANK)
-- Find the top 2 highest-paid employees in each department.
-- ============================================================================
WITH CTE AS
(
    SELECT
        *,
        DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS dr
    FROM Employees WITH(NOLOCK)
)
SELECT
    fname,
    department,
    salary
FROM CTE
WHERE dr <= 2;


-- ============================================================================
-- 7. ABOVE AVERAGE SALARY
-- Find employees who earn more than the average salary of their
-- respective department using a CTE and INNER JOIN.
-- ============================================================================
WITH CTE AS
(
    SELECT
        AVG(SALARY) AS AVGSALARY,
        DEPARTMENT
    FROM EMPLOYEES WITH(NOLOCK)
    GROUP BY DEPARTMENT
)
SELECT
    E2.FNAME,
    E2.DEPARTMENT,
    E2.SALARY,
    E1.AVGSALARY
FROM CTE E1
INNER JOIN EMPLOYEES E2
    ON E1.DEPARTMENT = E2.DEPARTMENT
WHERE E2.SALARY > E1.AVGSALARY
ORDER BY AVGSALARY, salary ASC;


-- ============================================================================
-- 8. EMPLOYEE TENURE CATEGORIZATION
-- Categorize employees as Junior (<2 yrs), Mid-level (2-5 yrs), or
-- Senior (>5 yrs) based on their time since hire_date.
-- ============================================================================
WITH CTE AS
(
    SELECT
        DATEDIFF(MONTH, hire_date, GETDATE()) / 12 AS TotalYear,
        *
    FROM Employees WITH(NOLOCK)
)
SELECT
    fname,
    department,
    salary,
    hire_date,
    Job_title,
    TotalYear,
    CASE
        WHEN TotalYear < 2 THEN 'junior'
        WHEN TotalYear BETWEEN 2 AND 5 THEN 'Mid-level'
        ELSE 'Senior'
    END AS Category
FROM CTE
ORDER BY TotalYear ASC;


-- ============================================================================
-- 9. DUPLICATE NAMES
-- Find groups of employees who share the exact same First Name and Last Name.
-- ============================================================================
SELECT
    FNAME,
    LNAME,
    COUNT(EMPID) AS TOTALEMP
FROM EMPLOYEES WITH(NOLOCK)
GROUP BY FNAME, LNAME
HAVING COUNT(empid) > 1;


-- ============================================================================
-- 10. DEPARTMENT CATEGORIZATION
-- Classify departments into 'Technical' and 'Non-Technical' categories.
-- ============================================================================
SELECT
    department,
    CASE
        WHEN department IN ('Tech', 'IT', 'Data', 'Engineering') THEN 'Technical'
        ELSE 'Non-Technical'
    END AS Category
FROM Employees WITH(NOLOCK)
ORDER BY Category ASC;


-- ============================================================================
-- 11. RUNNING TOTAL SALARY
-- Calculate a cumulative running total of salaries ordered by hire date.
-- ============================================================================
SELECT 
    fname, 
    salary, 
    FORMAT(hire_date, 'dd-MMM-yyyy') AS Hire_date,
    SUM(salary) OVER(ORDER BY hire_date ASC) AS running_salary
FROM Employees WITH(NOLOCK);
