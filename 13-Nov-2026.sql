

select fname, lname, dept_name from Employees e with(nolock)
inner join Departments d with(nolock) on e.dept_id = d.dept_id
order by dept_name asc



select fname, lname, dept_name from Employees e with(nolock)
right join Departments d with(nolock) on e.dept_id = d.dept_id
order by  dept_name desc


select fname, lname, dept_name from Employees e with(nolock)
full outer join  Departments d with(nolock) on e.dept_id = d.dept_id
order by  dept_name desc



select e2.*,e1.* from Employees e1 with(nolock)
join Employees e2 on e1.manager_id = e2.emp_id


select d.dept_name, p.project_name from Departments d with(nolock)
full join Projects p with(nolock) on d.dept_id = p.dept_id
group by dept_name, project_name
having count(dept_name) > 1 or count(project_name) > 1


select d.dept_name, p.project_name from Departments d with(nolock)
full join Projects p with(nolock) on d.dept_id = p.dept_id
group by dept_name, project_name





