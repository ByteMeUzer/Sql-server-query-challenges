-- ======================================================
-- Database: Hard_Level_DB
-- Topic: Function Use - Date Functions
-- File: Functions_Q1_to_Q4.sql
-- ======================================================
use Hard_Level_DB
GO

-- ------------------------------------------------------
-- Extra Practice
-- ------------------------------------------------------
select * from Employees with(nolock)
order by hire_date desc
GO

select dateadd(YEAR, 3, hire_date) as date_diff from Employees with(nolock)
order by hire_date desc
GO

-- ------------------------------------------------------
-- Q1. Show employee name, hire date, and hire year, hire month, and hire day in separate columns.
-- ------------------------------------------------------
SELECT CONCAT_WS('-', FNAME, LNAME) AS FULLNAME,
HIRE_DATE,
YEAR(HIRE_DATE) AS YEARS,
MONTH(HIRE_DATE) AS MONTHS,
DAY(HIRE_DATE) AS EMP_DAY,
format(hire_date, 'MMMM') as month_name,
format(hire_date, 'dddd') as month_name
FROM EMPLOYEES WITH(NOLOCK)
GO

-- ------------------------------------------------------
-- Q2. Show employee name, hire date, and how many years completed in company till today.
-- ------------------------------------------------------
select CONCAT_WS('-', FNAME, LNAME) AS FULLNAME,
HIRE_DATE,
cast(datediff(MONTH, hire_date, getdate())/12.0 as decimal(10, 1)) as total
from Employees with(nolock)
GO

-- ------------------------------------------------------
-- Q3. Find employees who joined in year 2023. Show employee name and hire date.
-- ------------------------------------------------------
select * from Employees with(nolock)
where year(hire_date) = 2023
GO

-- ------------------------------------------------------
-- Q4. Show project name, start date, end date, and total project days between start date and end date. Projects with no end date should also come.
-- [STRIPPED 72 bytes], start_date, end_date, 
datediff(DAY, start_date, end_date) as total_days
from Projects with(nolock)
order by total_days desc
GO