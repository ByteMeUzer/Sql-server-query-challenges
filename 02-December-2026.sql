-- ======================================================
-- Database: HARD_LEVEL_DB
-- Topic: Window Functions - Day 1
-- ======================================================
USE HARD_LEVEL_DB;
GO

-- ------------------------------------------------------
-- 1. Highest Paid Employee In Each Department
-- ------------------------------------------------------
WITH RankedDept AS (
    SELECT
        e.fname,
        e.lname,
        d.dept_name,
        e.salary,
        DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS dr
    FROM dbo.Employees AS e
    INNER JOIN dbo.Departments AS d
        ON e.dept_id = d.dept_id
)
SELECT fname, lname, dept_name, salary
FROM RankedDept
WHERE dr = 1
ORDER BY salary DESC;

-- ------------------------------------------------------
-- 2. Company Ranking - RANK vs DENSE_RANK
-- ------------------------------------------------------
SELECT
    e.fname,
    e.lname,
    e.salary,
    RANK() OVER (ORDER BY e.salary DESC) AS rank_no,
    DENSE_RANK() OVER (ORDER BY e.salary DESC) AS dense_rank_no
FROM dbo.Employees AS e
ORDER BY e.salary DESC;

-- ------------------------------------------------------
-- 3. Salary Difference From Previous Salary
-- ------------------------------------------------------
SELECT
    e.emp_id,
    e.fname,
    e.lname,
    sh.new_salary AS current_salary,
    LAG(sh.new_salary) OVER (PARTITION BY e.emp_id ORDER BY sh.change_date ASC, sh.history_id ASC) AS previous_salary,
    sh.new_salary - LAG(sh.new_salary) OVER (PARTITION BY e.emp_id ORDER BY sh.change_date ASC, sh.history_id ASC) AS salary_diff
FROM dbo.Employees AS e
INNER JOIN dbo.Salary_History AS sh
    ON e.emp_id = sh.emp_id;

-- ------------------------------------------------------
-- 4. Running Total Salary By Joining Order
-- ------------------------------------------------------
SELECT
    e.fname,
    e.lname,
    d.dept_name,
    e.hire_date,
    e.salary,
    SUM(e.salary) OVER (PARTITION BY e.dept_id ORDER BY e.hire_date ASC) AS running_total_salary
FROM dbo.Employees AS e
INNER JOIN dbo.Departments AS d
    ON e.dept_id = d.dept_id;

-- ------------------------------------------------------
-- 5. Next Project Assigned Date
-- ------------------------------------------------------
SELECT
    e.emp_id,
    e.fname,
    e.lname,
    ep.project_id,
    ep.assigned_date AS current_assigned_date,
    LEAD(ep.assigned_date) OVER (PARTITION BY e.emp_id ORDER BY ep.assigned_date ASC) AS next_assigned_date
FROM dbo.Employees AS e
LEFT JOIN dbo.Employee_Projects AS ep
    ON e.emp_id = ep.emp_id;