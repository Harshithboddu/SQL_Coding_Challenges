use supermarket;
show tables;

insert into orders_date(cust_id , prod_id , prod_name , purchase_date)
values ("hsm1","spic1","mobile","2024-10-12"),
("hsm2","spic8","ssd","2023-08-28"),
("hsm4","spic10","mixer","2025-01-15"),
("hsm6","spic2","ram","2023-08-28"),
("hsm8","spic3","laptop","2025-01-15");

select o.cust_id ,o.cust_name , o.city ,od.cust_id , od.prod_id,od.prod_name
from orders as o 
left join orders_date as od on o.cust_id = od.cust_id
union
select o.cust_id ,o.cust_name , o.city , od.cust_id , od.prod_id,od.prod_name
from orders as o 
right join orders_date as od 
on o.cust_id = od.cust_id;
