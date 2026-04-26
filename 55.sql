use employeedetails;
show tables;
create table employeesalary(
	empid int auto_increment primary key,
    name varchar(50),
    department varchar(50),
    salary float);

insert into employeesalary(name , department , salary)
values ("harsha","IT",85623.02),
("kiran","sales",25360.32),
("charan","HR",95362.03),
("mani","IT",62312.30),
("ganesh","IT",85623.02),
("deepthi","sales",69231.32),
("keerthy","HR",69235.03),
("kanya","IT",52310.30);

select department , avg(salary) from employeesalary group by department having avg(salary)>50000;
    