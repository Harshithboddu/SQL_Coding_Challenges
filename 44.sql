use supermarket;
show tables;
create table sales(
	id int auto_increment primary key,
    prod_id varchar(50),
    city varchar(50));

insert into sales( prod_id,city) values
("ele","chennai"),
("wood","chennai"),
("baker","jaipur"),
("food","hyderabad"),
("machine","chennai"),
("ele","hyderabad"),
("ele","patna"),
("ele","chennai");

select city , count(prod_id) from sales group by city;

