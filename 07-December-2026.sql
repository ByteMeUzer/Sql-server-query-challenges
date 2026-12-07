-- ======================================================
-- Database: HARD_LEVEL_DB
-- Topic: Medium Level - 7 Dec 2026
-- File: 03_Medium_Level_7Dec.sql
-- ======================================================
USE HARD_LEVEL_DB;
GO

SELECT * FROM INFORMATION_SCHEMA.TABLES ORDER BY TABLE_TYPE ASC;
GO

-- ------------------------------------------------------
-- 1. Departments With Employee Count
-- ------------------------------------------------------
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_emp
FROM Employees e WITH (NOLOCK)
RIGHT JOIN Departments d WITH (NOLOCK)
    ON e.dept_id = d.dept_id
GROUP BY
    d.dept_name,
    d.dept_id
ORDER BY total_emp DESC;
GO

-- ------------------------------------------------------
-- 2. Employees With No Project
-- ------------------------------------------------------
SELECT
    d.dept_name,
    e.*
FROM Employees e WITH (NOLOCK)
LEFT JOIN Departments d WITH (NOLOCK)
    ON e.dept_id = d.dept_id
LEFT JOIN Employee_Projects ep WITH (NOLOCK)
    ON e.emp_id = ep.emp_id
WHERE ep.emp_id IS NULL;
GO

-- ------------------------------------------------------
-- 3. Projects Where Total Allocation > 100%
-- ------------------------------------------------------
SELECT
    p.project_name,
    COUNT(e.emp_id) AS total_emp,
    SUM(allocation_pct) AS total_allocation
FROM Employees e WITH (NOLOCK)
INNER JOIN Employee_Projects ep WITH (NOLOCK)
    ON e.emp_id = ep.emp_id
INNER JOIN Projects p WITH (NOLOCK)
    ON ep.project_id = p.project_id
GROUP BY p.project_name
HAVING SUM(ep.allocation_pct) > 100
ORDER BY total_emp DESC;
GO

-- ------------------------------------------------------
-- 4. Employees Above Department Average Salary
-- ------------------------------------------------------
WITH CTE AS (
    SELECT
        D.DEPT_ID,
        D.DEPT_NAME,
        AVG(E.SALARY) AS DEP_AVGSALARY
    FROM EMPLOYEES E WITH (NOLOCK)
    INNER JOIN DEPARTMENTS D WITH (NOLOCK)
        ON E.DEPT_ID = D.DEPT_ID
    GROUP BY
        DEPT_NAME,
        D.DEPT_ID
)
SELECT
    CONCAT_WS('-', E.FNAME, E.LNAME) AS FULLNAME,
    E.SALARY,
    FORMAT(CAST(ROUND(C.DEP_AVGSALARY, 2) AS DECIMAL(10, 2)), 'C', 'EN-IN') AS ROUNDAVG_AMOUNT,
    C.DEPT_NAME
FROM CTE C
INNER JOIN EMPLOYEES E WITH (NOLOCK)
    ON C.DEPT_ID = E.DEPT_ID
WHERE E.SALARY > C.DEP_AVGSALARY;
GO

-- ------------------------------------------------------
-- 5. Second Highest Salary In Company
-- ------------------------------------------------------
WITH CTE AS (
    SELECT
        e.fname,
        e.lname,
        d.dept_name,
        e.salary,
        DENSE_RANK() OVER (ORDER BY e.salary DESC) AS dr
    FROM Employees e WITH (NOLOCK)
    INNER JOIN Departments d WITH (NOLOCK)
        ON e.dept_id = d.dept_id
)
SELECT * FROM CTE
WHERE dr = 2
ORDER BY salary DESC;
GO