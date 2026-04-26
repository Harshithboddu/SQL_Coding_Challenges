use cognizant;

-- 1. Use If to determine if an employee salary is above or below the average salary.
select emp_id , name , salary , (select avg(Salary) from employee) as avg_salary , 
if(salary >(select avg(Salary) from employee) , "Salary is more than average","Salary less than the average salary") as result 
from employee;

-- 2.  Use case to categorize employees based on their salary ranges.(Low , med ,high)
select emp_id , name , salary ,
case 
when salary >=80000 then "High"
when salary >=50000  and salary <=80000 then "Mid"
when salary <=30000 then "Low"
else "Enter Correct Salary"
end as salary_ranges
from employee;

-- 3.Use 'rank' to rank the employees by their salary in ascending order.
select emp_id , name  , salary,
rank() over (order by salary asc) as rank_no from employee;

-- 4. use row number to assign a unique row number to each employee based on the salary.
select emp_id , name  , salary,
row_number() over (order by salary asc) as row_no from employee;










