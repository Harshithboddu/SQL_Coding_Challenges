use supermarket;
show tables;
describe customertableinfo;

alter table customertableinfo
add column email varchar(80);

insert into customertableinfo (custid,email)
values('sip1','sip1@gmail.com'),
('sip8',''),
('sip4','sip4@gmail.com');

select * from customertableinfo where email like "%gmail.com";



