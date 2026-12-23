/*
================================================================================
Database:    HARD_LEVEL_DB
Dialect:     T-SQL (SQL Server)
Description: Practice queries covering sorting, pagination, filtering, 
             pattern matching, and NULL handling.
================================================================================
*/

USE HARD_LEVEL_DB;
GO

-- =============================================================================
-- 1. METADATA & SCHEMA EXPLORATION
-- =============================================================================

-- Retrieve all tables and views in the database, ordered by type
SELECT * 
FROM INFORMATION_SCHEMA.TABLES 
ORDER BY TABLE_TYPE DESC;
GO


-- =============================================================================
-- 2. SORTING & PAGINATION
-- =============================================================================

-- Concatenate full name and format salary, sorted from highest to lowest
SELECT 
    CONCAT(FNAME, '-', LNAME) AS FULL_NAME, 
    FORMAT(SALARY, 'N2') AS MONTHLY_SALARY
FROM EMPLOYEES WITH (NOLOCK)
ORDER BY SALARY DESC;
GO

-- Retrieve the top 5 highest-paid employees
SELECT TOP 5 
    FNAME, 
    LNAME, 
    SALARY 
FROM EMPLOYEES WITH (NOLOCK) 
ORDER BY SALARY DESC;
GO

-- Retrieve employees ranked 6th to 10th by salary using a CTE and ROW_NUMBER
WITH SalaryRankCTE AS 
(
    SELECT 
        FNAME, 
        LNAME, 
        FORMAT(SALARY, 'N2') AS SALARY,
        ROW_NUMBER() OVER (ORDER BY SALARY DESC) AS RN
    FROM EMPLOYEES WITH (NOLOCK)
)
SELECT 
    FNAME, 
    LNAME, 
    SALARY, 
    RN
FROM SalaryRankCTE 
WHERE RN BETWEEN 6 AND 10;
GO

-- List departments ordered by budget from lowest to highest
SELECT 
    DEPT_NAME, 
    BUDGET
FROM DEPARTMENTS WITH (NOLOCK)
ORDER BY BUDGET ASC;
GO

-- List projects alphabetically by project name
SELECT 
    PROJECT_NAME, 
    STATUS
FROM PROJECTS WITH (NOLOCK)
ORDER BY PROJECT_NAME ASC;
GO


-- =============================================================================
-- 3. FILTERING & PATTERN MATCHING
-- =============================================================================

-- Find employees in Bangalore earning more than 70,000
SELECT 
    FNAME, 
    LNAME, 
    SALARY, 
    CITY 
FROM EMPLOYEES WITH (NOLOCK)
WHERE CITY = 'Bangalore'
  AND SALARY > 70000
ORDER BY SALARY ASC;
GO

-- Find employees in Mumbai or Delhi earning less than 60,000
SELECT 
    FNAME, 
    LNAME, 
    SALARY, 
    CITY 
FROM EMPLOYEES WITH (NOLOCK)
WHERE CITY IN ('Mumbai', 'Delhi')
  AND SALARY < 60000
ORDER BY SALARY ASC;
GO

-- Find employees with a salary between 60,000 and 90,000 (inclusive)
SELECT 
    FNAME, 
    LNAME, 
    SALARY, 
    CITY 
FROM EMPLOYEES WITH (NOLOCK)
WHERE SALARY BETWEEN 60000 AND 90000
ORDER BY SALARY ASC;
GO

-- Find employees whose email address contains 'sharma'
SELECT 
    FNAME, 
    LNAME, 
    EMAIL
FROM EMPLOYEES WITH (NOLOCK)
WHERE EMAIL LIKE '%sharma%';
GO


-- =============================================================================
-- 4. JOINS & NULL CHECKS
-- =============================================================================

-- Find employees who are not assigned to any department
SELECT 
    e.* 
FROM EMPLOYEES e WITH (NOLOCK)
LEFT JOIN DEPARTMENTS d 
    ON e.DEPT_ID = d.DEPT_ID
WHERE e.DEPT_ID IS NULL;
GO

-- Find top-level employees who do not report to a manager
SELECT * 
FROM EMPLOYEES WITH (NOLOCK)
WHERE MANAGER_ID IS NULL;
GO
