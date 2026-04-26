/*
SELECT Statement
1. Retrieve the 2nd highest salary from an Employee table without using MAX() or LIMIT.
2. Fetch all employees who have the same salary as at least one other employee.
3. Get the list of employees whose names start and end with the same letter.
4. Retrieve the top 3 departments with the maximum number of employees.
5. Fetch all employees who joined in the last 6 months.

------------------------------------------------------------------
1. Retrieve all employees whose salary is greater than 60,000.
2. Display employees working in department 20 ordered by salary descending.
3. Find employees whose name starts with ‘A’.
4. Get the list of employees who don’t have a manager.
5. Find the distinct salaries in the table.
6. Show employees hired after 01-JAN-2021.
7. List the top 3 highest salaries.
8. Find the second highest salary without using MAX.
9. Display employees whose salary is between 45,000 and 80,000.
10. Count the number of employees in each department.
11. Retrieve employees who earn more than the average salary.
12. Show employees who joined in the year 2022.
13. Find employees whose name ends with ‘a’.
14. List employees whose salary is the same as another employee.
15. Get the employee(s) with the minimum salary in each department.
16. Find employees who joined before their manager.
17. Show employees with names containing ‘an’.
18. Retrieve all department IDs that have more than 2 employees.
19. Get employees sorted by department first, then by salary descending.
20. Find employees who earn more than their manager.
*/

create database cognizant;
use cognizant;
show tables;
select * from employee;
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    name VARCHAR(100),
    job_title VARCHAR(50),
    salary INT,
    department_id INT,
    manager_id INT,
    join_date DATE
);

INSERT INTO Employee VALUES
(1, 'John', 'Doe', 'John Doe', 'Manager', 90000, 101, NULL, '2018-03-15'),
(2, 'Alice', 'Smith', 'Alice Smith', 'Developer', 75000, 101, 1, '2020-06-10'),
(3, 'Bob', 'Brown', 'Bob Brown', 'Developer', 75000, 101, 1, '2021-01-20'),
(4, 'Charlie', 'Davis', 'Charlie Davis', 'Tester', 60000, 102, 5, '2021-11-01'),
(5, 'David', 'Wilson', 'David Wilson', 'Manager', 85000, 102, NULL, '2019-02-01'),
(6, 'Eva', 'Taylor', 'Eva Taylor', 'Developer', 50000, 103, 8, '2022-07-18'),
(7, 'Frank', 'Miller', 'Frank Miller', 'Intern', 30000, 101, 2, '2023-05-01'),
(8, 'Grace', 'Lee', 'Grace Lee', 'Manager', 95000, 103, NULL, '2017-09-10'),
(9, 'Helen', 'Clark', 'Helen Clark', 'Tester', 62000, 103, 8, '2021-12-25'),
(10, 'Ian', 'Wright', 'Ian Wright', 'Developer', 70000, 102, 5, '2024-01-05');

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);


INSERT INTO Department VALUES
(101, 'HR'),
(102, 'Finance'),
(103, 'IT');


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    order_date DATE
);

INSERT INTO Orders VALUES
(201, 1, 5000.00, '2025-01-10'),
(202, 2, 12000.00, '2025-02-15'),
(203, 3, 7000.00, '2025-02-28'),
(204, 4, 3000.00, '2025-03-05'),
(205, 2, 9000.00, '2025-03-22'),
(206, 1, 11000.00, '2025-04-10'),
(207, 3, 15000.00, '2025-04-20');

select distinct salary from employee e1 where 2 = (select count(distinct salary) from employee e2 where e2.salary>=e1.salary);

select emp_id, name , salary from employee e1 where exists ( select 1 from employee e2 where e1.salary = e2.salary and e1.emp_id<> e2.emp_id);

select * from employee where left (name ,1 )= right (name , 1);

select department_id , count(*) as emp_count from employee group by department_id order by emp_count desc limit 3;

select * from employee where join_date >=date_sub(curdate(),interval 24 month);

select * from employee where salary >=60000;

select * from employee where department_id = 102 order by salary desc;

select * from employee where name like "a%";

select * from employee where job_title <>"manager";

select Distinct salary from employee order by salary desc;

select * from employee where join_date >="2021-01-01" order by join_date desc;

select * from employee order by salary desc limit 3;

select * from employee order by salary desc limit 1,1;

select * from employee where salary >=45000 and salary<=80000;

select department_id , count(*) as emp_count from employee group by department_id order by emp_count;

select * from employee where salary >= (select avg(salary) from employee);

select * from employee where join_date>="2022-01-01" and join_date<="2022-12-31";

select * from employee where name like "%a";

select * from employee e1 where exists (select 1 from employee e2  where e1.salary = e2.salary and e1.emp_id<>e2.emp_id);

select department_id , min(salary) as min_salary from employee group by department_id;

update employee set join_date="2015-01-01" where emp_id=2;
update employee set salary=100000 where emp_id=2;


SELECT e.emp_id, e.name AS employee_name, e.join_date AS emp_join_date,
       m.emp_id AS manager_id, m.name AS manager_name, m.join_date AS mgr_join_date
FROM Employee e
JOIN Employee m
  ON e.manager_id = m.emp_id
WHERE e.join_date < m.join_date;

select * from employee where name like "%an%";

select department_id , count(*) as emp_count from employee group by department_id having count(*) > 3 order by emp_count desc;

select * from employee order by department_id asc , salary desc;

SELECT e.emp_id, e.name AS employee_name, e.salary AS emp_salary,
       m.emp_id AS manager_id, m.name AS manager_name, m.salary AS mgr_salary
FROM Employee e
JOIN Employee m
  ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;