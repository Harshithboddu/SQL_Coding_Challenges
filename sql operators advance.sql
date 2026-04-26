/*
SQL Operators
1. Write a query to display employees who earn between 50,000 and 80,000 but are not from the “HR” department.
2. Retrieve employees whose job title is either "Developer" or "Tester" but not "Intern".
3. Find all employees who do not have a manager assigned (manager_id IS NULL).
4. Fetch employees whose salary is greater than the average salary of all employees.
5. List all employees who have the same job title as "John Doe" using IN operator.
--------------------------------------------------------------------------------------
Questions on SQL Operators

1. *Arithmetic Operators (+, -, , /, %)
1. Display employee name, salary, and annual salary (salary * 12).
2. Show employee name and salary after adding a 10% bonus.
3. Find employees whose salary when doubled (salary * 2) exceeds 1,50,000.
4. Show employee name and the remainder when salary is divided by 1000.

2. Comparison Operators (=, !=, <, >, <=, >=)
5. Find employees whose salary = 75,000.
6. Display employees whose salary is not equal to 60,000.
7. Retrieve employees with salary greater than 70,000.
8. Show employees hired on or after 2021-01-01.

3. Logical Operators (AND, OR, NOT)
9. Find employees working in department 20 AND salary > 50,000.
10. Get employees from department 10 OR earning more than 80,000.
11. List employees who are not in department 30.
12. Show employees who joined after 2020 AND have salary < 70,000.

4. BETWEEN, IN, LIKE
13. Find employees whose salary is between 50,000 and 80,000.
14. Retrieve employees who work in department 10, 20, or 30 (use IN).
15. Show employees whose name starts with R.
16. Find employees whose name contains an.
17. Show employees whose name ends with a.

5. IS NULL / IS NOT NULL
18. Find employees who don’t have a manager (manager_id IS NULL).
19. Show employees who have a manager (manager_id IS NOT NULL).

6. DISTINCT
20. List all distinct department IDs from the Employee table.
21. Show all distinct salaries in ascending order.

7. Set Operators (UNION, INTERSECT, EXCEPT / MINUS)
(If supported by DBMS) 22. Get list of employees in department 10 UNION department 20.
23. Find employees who are in department 10 INTERSECT earning above 60,000.
24. Get employees in department 30 but NOT in department 20 (EXCEPT / MINUS).
*/

use cognizant;
show tables;

/*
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
*/

select * from employee where salary>= 50000 and salary<=80000 and department_id <> "101";

select * from employee where job_title IN ("developer","tester") and job_title<>"intern";

select * from employee where manager_id is null;

select * from employee where salary >= (select avg(salary) from employee);

select * from employee where job_title in (select job_title from employee where name ='john Doe');

select name , salary , salary*12 as annual_salary from employee;

select name , salary*1.1 as bonus_salary from employee;

select name , salary, salary*2 as double_salary from employee where salary*2 <=150000;

select name , salary , salary/1000 as remainder from employee;

select * from employee where salary =75000;

select * from employee where salary <>60000;

select * from employee where salary >=70000;

select * from employee where join_date >="2021-01-01"order by join_date desc;

select * from employee where department_id = 101 and salary >50000;

select * from employee where department_id =102 or salary>80000;

select * from employee where department_id <> 103;

select * from employee where join_date >= "2021-01-01" and salary <70000;

select * from employee where salary between 50000 and 80000;

select * from employee where department_id in ("101","102","103");

select * from employee where name like "e%";

select * from employee where name like "%an%";

select * from employee where name like "%t";

select * from employee where manager_id is null;

select * from employee where manager_id is not null;

select distinct department_id from employee;

select distinct salary from employee order by salary asc;

SELECT * FROM employee WHERE department_id = 101
UNION
SELECT * FROM employee WHERE department_id = 102;

SELECT * FROM employee WHERE department_id = 101 and salary > 60000;

SELECT * FROM employee WHERE department_id = 102 AND department_id <> 103;