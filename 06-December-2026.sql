-- ======================================================
-- Database: HARD_LEVEL_DB
-- Topic: Window Functions - Day 2
-- Date: 4 Dec 2026
-- ======================================================
USE HARD_LEVEL_DB;
GO

-- ------------------------------------------------------
-- 1. Divide Employees Into 4 Groups By Salary
-- Group 1 = Highest Salary, Group 4 = Lowest Salary
-- ------------------------------------------------------
WITH GroupedEmployees AS (
    SELECT
        emp_id,
        fname,
        lname,
        salary,
        NTILE(4) OVER (ORDER BY salary DESC) AS groups
    FROM dbo.Employees
)
SELECT
    emp_id,
    fname,
    lname,
    salary,
    groups,
    CASE
        WHEN groups = 1 THEN 'G-A'
        WHEN groups = 2 THEN 'G-B'
        WHEN groups = 3 THEN 'G-C'
        ELSE 'G-D'
    END AS category
FROM GroupedEmployees;

-- ------------------------------------------------------
-- 2. First Joined Employee Info On Every Row
-- ------------------------------------------------------
SELECT
    e.fname AS emp_fname,
    e.lname AS emp_lname,
    d.dept_name,
    e.hire_date AS emp_hire_date,
    FIRST_VALUE(e.fname) OVER (PARTITION BY e.dept_id ORDER BY e.hire_date ASC) AS first_emp_fname,
    FIRST_VALUE(e.lname) OVER (PARTITION BY e.dept_id ORDER BY e.hire_date ASC) AS first_emp_lname,
    FIRST_VALUE(e.hire_date) OVER (PARTITION BY e.dept_id ORDER BY e.hire_date ASC) AS first_emp_hire_date
FROM dbo.Employees AS e
INNER JOIN dbo.Departments AS d
    ON e.dept_id = d.dept_id
ORDER BY d.dept_name, e.hire_date;

-- ------------------------------------------------------
-- 3. Last Salary On Every History Row
-- ------------------------------------------------------
SELECT
    e.fname,
    e.lname,
    sh.change_date,
    sh.new_salary AS current_history_salary,
    LAST_VALUE(sh.new_salary) OVER (
        PARTITION BY sh.emp_id
        ORDER BY sh.change_date ASC, sh.history_id ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS last_salary
FROM dbo.Employees AS e
INNER JOIN dbo.Salary_History AS sh
    ON e.emp_id = sh.emp_id
ORDER BY e.emp_id, sh.change_date;

-- ------------------------------------------------------
-- 4. Employees Above Department Average Salary
-- ------------------------------------------------------
WITH DeptAvg AS (
    SELECT
        d.dept_id,
        d.dept_name,
        AVG(e.salary) AS avg_salary
    FROM dbo.Employees AS e
    INNER JOIN dbo.Departments AS d
        ON e.dept_id = d.dept_id
    GROUP BY d.dept_id, d.dept_name
)
SELECT
    e.emp_id,
    e.fname,
    e.lname,
    c.dept_name,
    e.salary,
    c.avg_salary
FROM DeptAvg AS c
INNER JOIN dbo.Employees AS e
    ON c.dept_id = e.dept_id
WHERE e.salary > c.avg_salary;

-- ------------------------------------------------------
-- 5. Salary Of Previous Joined Employee
-- ------------------------------------------------------
SELECT
    e.fname,
    e.lname,
    e.salary,
    e.hire_date,
    LAG(e.salary) OVER (ORDER BY e.hire_date ASC) AS previous_emp_salary
FROM dbo.Employees AS e
ORDER BY e.hire_date ASC;