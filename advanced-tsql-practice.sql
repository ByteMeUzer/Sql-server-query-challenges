-- ======================================================
-- Database: HARD_LEVEL_DB
-- Topic: Practice Queries - 10 Dec 2026
-- File: 05_10Dec_Practice.sql
-- ======================================================
USE HARD_LEVEL_DB;
GO

-- ------------------------------------------------------
-- 0. All Employees Ordered By Emp ID Desc
-- ------------------------------------------------------
SELECT *
FROM dbo.Employees
ORDER BY emp_id DESC;
GO

-- ------------------------------------------------------
-- 1. 3rd Highest Salary In Whole Company
-- Without Using TOP. Show Salary Only.
-- ------------------------------------------------------
WITH RankedSalary AS (
    SELECT
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS rk
    FROM dbo.Employees
)
SELECT DISTINCT salary
FROM RankedSalary
WHERE rk = 3;
GO

-- ------------------------------------------------------
-- 2. Which Department Hired The Most People
-- In Last 2 Years (2024 + 2025)
-- ------------------------------------------------------
SELECT TOP 1
    d.dept_name,
    COUNT(e.emp_id) AS total_emp
FROM dbo.Employees AS e
INNER JOIN dbo.Departments AS d
    ON e.dept_id = d.dept_id
WHERE YEAR(e.hire_date) IN (2024, 2025)
GROUP BY d.dept_name
ORDER BY total_emp DESC;
GO

-- ------------------------------------------------------
-- 3. Employees Who Have Same First Name
-- But Work In Different Cities
-- ------------------------------------------------------
SELECT
    e1.fname,
    e1.emp_id AS emp1_id,
    e2.emp_id AS emp2_id,
    e1.city AS emp1_city,
    e2.city AS emp2_city
FROM dbo.Employees AS e1
INNER JOIN dbo.Employees AS e2
    ON e1.fname = e2.fname
    AND e1.city <> e2.city
    AND e1.emp_id < e2.emp_id;
GO

-- ------------------------------------------------------
-- 4. For Each Department, How Much Less
-- The Next Employee Earns Compared To Previous One
-- Ordered By Salary DESC - LEAD Version (Correct)
-- ------------------------------------------------------
WITH SalaryOrdered AS (
    SELECT
        e.fname,
        d.dept_name,
        e.salary,
        LEAD(e.salary) OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS next_salary
    FROM dbo.Employees AS e
    INNER JOIN dbo.Departments AS d
        ON e.dept_id = d.dept_id
)
SELECT
    fname,
    dept_name,
    salary,
    next_salary,
    salary - next_salary AS salary_diff
FROM SalaryOrdered;
GO

-- ------------------------------------------------------
-- 5A. Find Duplicate Emails
-- [STRIPPED 65 bytes],
    COUNT(email) AS total
FROM dbo.Employees
GROUP BY email
HAVING COUNT(email) > 1;
GO

-- ------------------------------------------------------
-- 5B. Delete Duplicate Emails
-- Keep Only 1 With Lowest Emp ID
-- ------------------------------------------------------
WITH DuplicateEmails AS (
    SELECT
        emp_id,
        email,
        ROW_NUMBER() OVER (PARTITION BY email ORDER BY emp_id ASC) AS rn
    FROM dbo.Employees
)
DELETE FROM DuplicateEmails
WHERE rn > 1;
GO