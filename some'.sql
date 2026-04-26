use cognizant;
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

select department_id , avg(salary) as avg_salary from employee group by department_id having avg(salary)>60000;

SELECT CONCAT(last_name, ', ', first_name) AS FullName FROM Employee;

select name , length(name) as name_len from employee order by name_len desc;

select * from employee where join_date = (select max(join_date) from employee);

SELECT MONTH(order_date) AS month, SUM(amount) AS total_sales
FROM Orders
WHERE YEAR(order_date) = YEAR(CURDATE())
GROUP BY MONTH(order_date);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary INT,
    hire_date DATE,
    manager_id INT
);

INSERT INTO Employees (emp_id, name, department_id, salary, hire_date, manager_id) VALUES
(1, 'Ravi', 10, 60000, '2019-01-10', NULL),
(2, 'Sita', 20, 75000, '2020-03-15', 1),
(3, 'Ram', 10, 50000, '2021-07-20', 1),
(4, 'Anusha', 30, 80000, '2021-11-05', 2),
(5, 'Kiran', 20, 45000, '2022-02-17', 2),
(6, 'Ajay', 10, 90000, '2018-05-12', NULL),
(7, 'Rani', 30, 65000, '2023-06-30', 4);

select * from employee where join_date>'2022-01-01';


DELIMITER $$

CREATE FUNCTION CalculateAge(birth DATE) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, birth, CURDATE());
END $$

DELIMITER ;

SELECT first_name, last_name, CalculateAge(join_date) AS age
FROM employee;

