select Order_Date,Product_Name,Quantity,Category,City,Cost_Price,Unit_Price,Gross_Sales,Discount_Amount,Total_Amount
into table_profit
from Data;
select * from table_profit;
select Product_Name,Quantity,Gross_Sales,Cost_Price,Discount_Amount,
(Gross_Sales-Discount_Amount) as Net_Sales,
(Cost_Price*Quantity) as Total_Cost,
(Gross_Sales-Discount_Amount)-(Cost_Price*Quantity) as profit
from table_profit;
alter table table_profit
add profit float(2);
update table_Profit
set Profit = (Gross_Sales - Discount_Amount) - (Cost_Price * Quantity);
select profit from table_profit;
go
create view profit_by_city
as
select [City],
sum(Gross_Sales) as total_sales,
round(sum(Cost_Price),2) as total_cost,
round(sum(profit),2) as total_profit
from table_profit
group by City;
select * from profit_by_city;
go
create view product_profit
as
select Product_Name,
round(sum(Cost_Price),2) as total_cost,
round(sum(profit),2) as total_profit
from table_profit
group by Product_Name;
go
create view category_wise_profit
as
select Category,
round(sum(Cost_Price),2) as total_cost,
round(sum(profit),2) as total_profit
from table_profit
group by Category;
go
create view monthly_profit
as
select month(Order_Date) as monthly_profit,
sum(Total_Amount) as total_sales,
round(sum(profit),2) as total_profit
from table_profit
group by month(Order_Date);
select sum(Total_Amount) as total_sales,
round(sum(profit),2) as total_profit,
round(sum(profit)*100.0/nullif(sum(Total_Amount),0),2) as profit_margin_percentage
from table_profit;
select * from table_profit
where profit<0
order by profit desc;
go
create view discount_by_profit
as
select Discount_Amount,
round(sum(Total_Amount),2) as total_sales,
round(sum(profit),2) as total_profit
from table_profit
group by Discount_Amount;
go
create view profit_rank
as
select Product_Name,
round(sum(profit),2) as total_profit,
rank() over(order by sum(profit)desc) as profit_rank
from table_profit
group by Product_Name;