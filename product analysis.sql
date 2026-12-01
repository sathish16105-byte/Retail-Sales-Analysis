select Product_Name,
sum(Total_Amount) as total_sales
from Data
group by Product_Name;
go
create view best_selling_products
as
select top 5
Product_Name,
sum(Total_Amount) as total_sales
from Data
group by Product_Name
order by sum(Total_Amount) desc;
go 
create view lowest_selling_product
as
select top 5
Product_Name,
sum(Total_Amount) as total_sales
from Data
group by Product_Name
order by sum(Total_Amount) asc;
go
create view total_product_quantity
as
select
Category,
count(distinct[Product_Name]) as total_products,
sum(Quantity) as total_quantity,
sum(Total_Amount) as total_sales
from Data
group by Category;
select * from total_product_quantity;
go
create view total_quantity
as
select Product_Name,
sum(Quantity) as total_quantity
from Data
group by Product_Name;
go
create view product_profitmargin
as
select
Product_Name,
sum(Total_Amount) as total_sales,
round(sum(profit),2) as total_profit,
round(sum(Profit)*100.0/nullif(sum(Total_Amount),0),2) as profit_margin
from table_profit
group by Product_Name;
go
create view monthly_sales
as
select
month(Order_Date) as Sales_Month,
Product_Name,
sum(Total_Amount) as Total_Sales
from Data
group by
month([Order_Date]),
Product_Name;