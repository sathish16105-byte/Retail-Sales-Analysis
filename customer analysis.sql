use projectdb;
select Customer_Name,
count(distinct[Customer_ID]) as customer_count
from Data
group by Customer_Name;
select avg(Customer_Age) as average_age
from Data;
go
create view customers_by_city
as
select City,
count(distinct[Customer_ID]) as customer_count
from Data
group by City;
select Gender,
count(distinct[Customer_ID]) as genderofcustomer
from Data
group by Gender;
go
create view age_wise_customers
as
select
case
when Customer_Age < 25 then 'Below 25'
when Customer_Age BETWEEN 25 AND 35 then '25-35'
when Customer_Age BETWEEN 36 AND 45 then '36-45'
when Customer_Age BETWEEN 46 AND 55 then '46-55'
else 'Above 55'
end as Age_Group,
count(distinct[Customer_ID]) as total_customers
from Data
group by 
case
when Customer_Age < 25 then 'Below 25'
when Customer_Age BETWEEN 25 AND 35 THEN '25-35'
when Customer_Age BETWEEN 36 AND 45 THEN '36-45'
when Customer_Age BETWEEN 46 AND 55 THEN '46-55'
else 'Above 55'
end;
go
create view top_10_customers
as
select top 10
Customer_ID,Customer_Name,
sum(Total_Amount) as total_Sales
from Data
group by Customer_ID,Customer_Name
order by sum(Total_Amount) desc;
select * from top_10_customers;
select Customer_ID,Customer_Name,
count(distinct[Order_ID]) as total_orders
from Data
group by Customer_ID,Customer_Name;
select Customer_ID,Customer_Name,
count(distinct[Order_ID]) as total_orders
from Data
group by Customer_ID,Customer_Name
having count(distinct[Order_ID])>5;
