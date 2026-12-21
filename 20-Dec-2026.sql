

select fname, lname, city,  salary from Employees with(nolock)
where city in ('delhi', 'mumbai')
order by salary desc


select fname, lname, job_title  from Employees with(nolock)
where salary > 90000
order by salary desc


select dept_name, location, budget from Departments with(nolock)
where location in ('mumbai')
order by budget desc


select fname, lname, hire_date from Employees with(nolock)
where lname like '%a'
order by hire_date desc



select top 3 fname, lname, salary 
from Employees with(nolock)
order by salary desc