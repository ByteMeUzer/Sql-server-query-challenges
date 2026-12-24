
select * from sys.databases order by database_id desc

use Hard_Level_DB

select * from INFORMATION_SCHEMA.TABLES order by TABLE_TYPE asc


select * from Max_Allocation with(nolock)


select count(emp_id) as total_emp, 
sum(salary) as total_salary, 
max(salary) as max_salary, 
min(salary) as min_salary
from Employees with(nolock)


select e.dept_id, d.dept_name, count(emp_id) as total_emp, cast(avg(salary) as decimal (10, 2)) as avg_salary
from Employees e with(nolock)
inner join Departments d with(nolock) on e.dept_id = d.dept_id 
group by e.dept_id, d.dept_name
order by total_emp desc


select d.dept_name, sum(e.salary) as total_salary
from Employees e with(nolock)
inner join Departments d with(nolock) on e.dept_id = d.dept_id
group by d.dept_name 
having sum(e.salary) > 200000
order by total_salary desc



select city , count(emp_id) as total_emp from Employees with(nolock) 
group by city
having count(emp_id) > 2
order by total_emp desc



with cte as 
(
	select *,
	DENSE_RANK() over(partition by job_title order by salary desc) sr
	from Employees with(nolock)
)
select job_title, salary from cte 
where sr = 1
order by salary desc










