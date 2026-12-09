-- ======================================================
-- Database: HARD_LEVEL_DB
-- Topic: 8 Dec 2026 - 5 Questions
-- File: 04_8Dec_Questions.sql
-- ======================================================

SELECT * FROM sys.databases ORDER BY database_id DESC;
GO

USE Hard_Level_DB;
GO

SELECT * FROM INFORMATION_SCHEMA.TABLES ORDER BY TABLE_TYPE ASC;
GO

-- ------------------------------------------------------
-- 1. Same Department As Manager, Different City
-- [STRIPPED 66 bytes](e1.fname, '-', e1.lname) AS emp_name,
select concat(e1.fname,'-',e1.lname) as emp_name,
    CONCAT(e2.fname, '-', e2.lname) AS manager_name,
    d.dept_name,
    e2.city,
    e1.city,
    e1.manager_id,
    e1.emp_id
FROM Employees e1 WITH (NOLOCK)
JOIN Employees e2
    ON e1.manager_id = e2.emp_id
INNER JOIN Departments d
    ON e1.dept_id = d.dept_id
WHERE e1.dept_id = e2.dept_id
    AND e1.city <> e2.city;
GO

-- ------------------------------------------------------
-- 2. Total Salary vs Department Budget
-- ------------------------------------------------------
SELECT
    d.dept_name,
    d.budget,
    SUM(salary) AS total_salary
FROM Employees e
INNER JOIN Departments d
    ON e.dept_id = d.dept_id
WHERE e.is_active = 1
GROUP BY
    d.dept_name,
    d.budget
HAVING SUM(salary) > budget;
GO

-- ------------------------------------------------------
-- 3. Projects Started In 2025 And Still Ongoing
-- ------------------------------------------------------
SELECT
    p.project_name,
    d.dept_name,
    p.start_date,
    d.budget
FROM Projects p WITH (NOLOCK)
INNER JOIN Departments d
    ON p.dept_id = d.dept_id
WHERE YEAR(start_date) = 2025
    AND p.end_date IS NULL
ORDER BY d.budget DESC;
GO

-- ------------------------------------------------------
-- 4. Employees Assigned To More Than 1 Project
-- ------------------------------------------------------
SELECT
    ep.emp_id,
    COUNT(ep.emp_id) AS total_assign_project
FROM Employees e WITH (NOLOCK)
INNER JOIN Employee_Projects ep
    ON e.emp_id = ep.emp_id
INNER JOIN Projects p
    ON ep.project_id = p.project_id
GROUP BY ep.emp_id
HAVING COUNT(*) > 1
ORDER BY total_assign_project DESC;
GO

-- ------------------------------------------------------
-- 5. Salary Hike Check
-- ------------------------------------------------------
SELECT
    sh.emp_id,
    COUNT(sh.emp_id) AS salary_hike_emp
FROM Employees e
INNER JOIN Salary_History sh
    ON e.emp_id = sh.emp_id
GROUP BY sh.emp_id
HAVING COUNT(sh.emp_id) > 1;
GO