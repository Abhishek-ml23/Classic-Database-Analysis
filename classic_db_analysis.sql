show databases;
use classicmodels_db;
show tables;
select * from customers;
select *from customers where country="Spain";
select *from customers where country="Spain" or country = "USA";
select *from customers where country in("USA","Germany");
select * from customers where country="USA" and creditlimit between 100000 and 150000;
select * from customers where customernumber = 103 or customernumber = 112;
select *from employees;
select *from offices;
select *from orderdetails;
select *from orders;
select distinct country from offices order by country;
select distinct country from customers order by country;
select distinct country from customers where country in (select distinct country from offices);
select customerNumber, count(customerNumber) as cntt from orders group by customerNumber having cntt>1;

select a.customerNumber, a.country, b.orderNumber, b.status
from customers a inner join orders b
on a.customerNumber = b.customerNumber
order by a.customerNumber;

select a.customerNumber, a.country, b.orderNumber, b.status
from customers a join orders b
on a.customerNumber = b.customerNumber
order by a.customerNumber;

select a.customerNumber, a.country, a.phone, b.orderNumber, b.status
from customers a join orders b
on a.customerNumber = b.customerNumber
where b.status = "Disputed";

select a.customerNumber, a.country, a.phone, b.orderNumber, b.status
from customers a join orders b
on a.customerNumber = b.customerNumber
where b.status = "Disputed"
and a.country not in("Spain");

select a.customerNumber, a.country, a.phone, b.orderNumber, b.status
from customers a join orders b
on a.customerNumber = b.customerNumber
where b.status = "Shipped"
and a.country not in("Spain");