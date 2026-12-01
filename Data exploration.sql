create database projectdb;
use projectdb;
select * from Data;
select count(*) as total_rows 
from Data;
exec sp_help 'Data';
alter table Data
alter column Order_Date date;
alter table Data
alter column Customer_Age int;
alter table Data
alter column Quantity int;
alter table Data
alter column Discount_Percent decimal(5,2);