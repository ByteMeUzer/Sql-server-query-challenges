-- ======================================================
-- Database: Hard_Level_DB
-- Topic: CTE + Join + Window Function Mix
-- Date: 29 Dec 2026
-- File: 29Dec_CTE_Join_Window.sql
-- ======================================================
use Hard_Level_DB
GO

-- ------------------------------------------------------
-- Q1. Using a CTE, first join employees with departments, then for each department rank employees by salary from highest to lowest. Show only rank 1 employees. Show employee name, department name, and salary.
-- ------------------------------------------------------
with cte as
(
	select fname, lname, d.dept_name, e.salary,
	DENSE_RANK() over(partition by d.dept_id order by salary desc) dr
	from Employees e with(nolock)
	inner join Departments d with(nolock) on e.dept_id = d.dept_id
)
select * from cte 
where dr = 1
GO

-- ------------------------------------------------------
-- Q2. Using a CTE, first join employees with salary history, then for each employee show current salary, previous salary, and difference. Show only rows where salary increased by more than 5000.
-- ------------------------------------------------------
with cte as 
(
	select concat(e.fname,'-',e.lname) as full_name,
	e.emp_id, 
	(sh.new_salary) as current_salary,
	lag(new_salary) over(partition by sh.emp_id order by sh.change_date asc) previous_salary
	from Employees e with(nolock)
	inner join Salary_History sh with(nolock) on e.emp_id = sh.emp_id
)
select *, (current_salary - previous_salary) as salary_diff  from cte
where (current_salary - previous_salary) > 5000
GO

-- ------------------------------------------------------
-- Q3. Using a CTE, first find total allocation per employee from employee projects, then rank employees by total allocation from highest to lowest in the whole company. Show employee name, total allocation, and rank.
-- My Attempt
-- ------------------------------------------------------
with cte as 
(
	select fname, lname,
	sum(allocation_pct) over(order by allocation_pct asc) allocation
	from Employees e with(nolock)
	inner join Employee_Projects ep with(nolock) on e.emp_id = ep.emp_id
)
select concat(fname, '-',lname) as full_name,
allocation,
rank() over(partition by fname, lname order by allocation desc) dr
from cte 
GO

-- ------------------------------------------------------
-- Q3. Solution
-- ------------------------------------------------------
WITH cte AS
(
    SELECT 
        e.emp_id,
        e.fname,
        e.lname,
        SUM(ep.allocation_pct) AS total_allocation
    FROM Employees e WITH(NOLOCK)
    INNER JOIN Employee_Projects ep WITH(NOLOCK) 
        ON e.emp_id = ep.emp_id
    GROUP BY e.emp_id, e.fname, e.lname
)
SELECT 
    CONCAT(fname, ' ', lname) AS full_name,
    total_allocation,
    DENSE_RANK() OVER (ORDER BY total_allocation DESC) AS dr
FROM cte
ORDER BY dr;
GO

-- ------------------------------------------------------
-- Q4. Using a CTE, first join employees with managers, then for each manager give row numbers to their direct reports ordered by hire date from oldest to newest. Show manager name, employee name, hire date, and row number.
-- ------------------------------------------------------
with cte as 
(
	select concat(e2.fname,'-',e2.lname) as manager_name,
	concat(e1.fname,'-',e1.lname) as emp_name,
	e1.hire_date
	from Employees e1 with(nolock)
	join Employees e2 with(nolock) on e1.manager_id = e2.emp_id
)
select *,
ROW_NUMBER() over(partition by manager_name order by hire_date  asc ) as rn
from cte 
GO

-- ------------------------------------------------------
-- Q5. Using a CTE, first join employees with departments and projects, then for each department show running total of project budget ordered by project start date. Show department name, project name, start date, budget, and running total.
-- ------------------------------------------------------
with cte as
(
select d.dept_name, d.dept_id, p.start_date, p.project_name, p.budget  
from Departments d with(nolock)
inner join Projects p on d.dept_id = p.dept_id
)
select dept_name, project_name, start_date, budget,
sum(budget) over(partition by dept_id order by start_date asc) running_total
from cte
GO