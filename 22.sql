use employeedetails;
show tables;
create table employeeid(
	id int primary key auto_increment ,
    name varchar (50),
    managerid varchar(10),
    salary float);
    
    insert into employeeid( name , managerid,salary)
    values ('harsha','air10',58922.03),
    ('krishna',NULL,52330.00),
    ('raju',Null,63002.09),
    ('mani','air02',95362.52),
    ('jyothi','air03',102563.95),
    ('sai',Null,75023.09),
    ('charan',Null,823620.00),
	('kiran',Null,452232.00), 
	('kanta',Null,800002.00),
	('sri',Null,50002.00),
	('konti',Null,63002.00),
	('kanna',Null,72502.09),
	('kaithi',Null,45002.09);

select* from employeeid order by salary DESC LIMIT 5;
    