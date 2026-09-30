-- ======================================================
-- Database: Hard_Level_DB
-- Topic: Function Use - String and Other Functions
-- File: Functions_Q5_to_Q10.sql
-- ======================================================
use Hard_Level_DB
GO

-- ------------------------------------------------------
-- Q5. Show employee full name in one column, and full name in capital letters in second column.
-- ------------------------------------------------------
select concat_ws(' - ', fname, upper(lname)) as fullname
from Employees with(nolock)
GO

-- ------------------------------------------------------
-- Q6. Show employee name and length of first name. Sort by length from highest to lowest.
-- ------------------------------------------------------
select fname, lname, LEN(fname) as lenght
 from Employees with(nolock)
 order by lenght desc
GO

-- ------------------------------------------------------
-- Q7. Show employee email and only the part before '@' in separate column.
-- ------------------------------------------------------
 select 
 LEFT(email, CHARINDEX('@', email) - 1) AS email_username
 from Employees with(nolock) 
GO

-- ------------------------------------------------------
-- Q8. Show employee name, salary, and salary after 10% hike. Round the new salary to 2 decimal places.
-- ------------------------------------------------------
 with cte as 
 (
	 select 
	 fname, lname, salary, 
	 cast((salary * 0.10) as int) as hike_salary
	 from employees with(nolock)
 )
 select 
 fname, lname, salary, hike_salary, (salary + hike_salary) as total_hike_salary
 from cte
 order by total_hike_salary desc
GO

-- ------------------------------------------------------
-- Q9. Show employee name and manager id. If manager id is empty, show 0 in place of empty.
-- ------------------------------------------------------
 select fname, lname, manager_id,
 case
	when manager_id is null then 0
	else manager_id
end as category
 from Employees with(nolock)
 order by manager_id desc
GO

-- ------------------------------------------------------
-- Q10. Show department name, budget, and budget in lakhs. Example: 9000000 should show as 90.
-- ------------------------------------------------------
 select dept_name, budget,
 cast((budget/100000) as decimal(10, 2)) as lake
 from Departments with(nolock)
 order by budget desc
GO