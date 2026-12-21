
select * from sys.databases order by database_id desc

use Hard_Level_DB

select * from INFORMATION_SCHEMA.TABLES order by TABLE_SCHEMA desc


select fname, lname, job_title, salary, hire_date
from Employees e with(nolock) 
inner join Departments d with (nolock) on e.dept_id = d.dept_id
where job_title in ('Developer')
order by hire_date asc


select fname, lname, city from Employees with(nolock) 
where fname like 'A%'
order by fname asc


select distinct city from Employees with(nolock)
order by city asc


select fname, lname, Salary, dept_name from Employees e with(nolock)
inner join Departments d with(nolock) on e.dept_id = d.dept_id  
where is_active = 0


select project_name, status, budget from Projects with(nolock)
where budget > 1000000
order by budget desc

