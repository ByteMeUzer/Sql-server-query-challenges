

select fname, lname, salary from Employees with(nolock)
where salary > (
select cast(avg(salary) as decimal (10, 2)) as avg_salary
from Employees with(nolock))
order by salary desc



with cte as 
(
	select avg(e.salary) avg_dpt_salary, d.dept_id, dept_name  from employees e with(nolock)
	inner join departments d with(nolock) on e.dept_id = d.dept_id
	group by d.dept_id, dept_name
)
select e.fname, e.lname, e.salary, c.dept_name, 
cast((c.avg_dpt_salary) as decimal(10, 2)) as dept_avg_salary from cte c
inner join employees  e on c.dept_id = e.dept_id
where e.salary > c.avg_dpt_salary



select d.dept_id, d.dept_name, avg(e.salary) as avg_salary from Employees e with(nolock)
inner join Departments d with(nolock) on e.dept_id = d.dept_id
group by d.dept_id, dept_name
having avg(e.salary) > 70000




WITH RECURSIVE EmployeeHierarchy AS (
    -- 1. Anchor Member: Rohan Mehra ko dhundhna (Level 0)
    SELECT 
        emp_id, 
        fname, 
        manager_id, 
        0 AS level
    FROM employees
    WHERE fname = 'Rohan'

    UNION ALL

    -- 2. Recursive Member: Niche ke saare direct aur indirect reports nikalna
    SELECT 
        e.emp_id, 
        e.fname, 
        e.manager_id, 
        eh.level + 1 AS level
    FROM employees e
    INNER JOIN EmployeeHierarchy eh 
        ON e.manager_id = eh.emp_id
)
-- 3. Final Result
SELECT 
    emp_id, 
    fname, 
    manager_id, 
    level
FROM EmployeeHierarchy
ORDER BY level, emp_id;



