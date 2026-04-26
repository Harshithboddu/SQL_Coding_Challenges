use supermarket;
show tables;
create table orders(
	id int auto_increment primary key,
    cust_id varchar(15),
    cust_name varchar(50),
    city varchar(50));
    
insert into orders(cust_id,cust_name,city)
values("hsm1","harsha","hyderabad"),
("hsm2","manikanta","delhi"),
("hsm3","kanna","chennai"),
("hsm4","keerthy","patna"),
("hsm5","deepthi","hyderabad");

create table orders_date(
	id int auto_increment primary key,
    cust_id varchar(15),
    prod_id varchar(15),
    prod_name varchar(15),
    purchase_date date);
    
insert into orders_date(cust_id,prod_id,prod_name,purchase_date)
values("hsm1","spic8","laptop","2024-08-25"),
("hsm1","spic2","mobile","2024-10-15"),
("hsm4","spic8","laptop","2024-04-02"),
("hsm1","spic6","washingmachine","2023-06-18"),
("hsm3","spic3","cooker","2025-01-12"),
("hsm2","spic8","laptop","2023-08-10"),
("hsm5","spic2","mobile","2022-03-03");

select *  from orders inner join orders_date on orders.cust_id = orders_date.cust_id;
  