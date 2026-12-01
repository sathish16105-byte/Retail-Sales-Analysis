use projectdb;
select * from Data;
select Customer_ID,Customer_Name,Customer_Age,Gender,Order_Date,Category,Product_Name,Quantity,Total_Amount,City,Customer_Segment,Sales_Channel
into Sales
from Data;
go
create view vw_Salesdetails
as
select count(Order_Id) as TotalOrders, count(Quantity) as TotalQuantitiesSold,
Product_Name,Category,City,sum(Total_Amount) as TotalSales
from Data
group by [Product_Name],[Category],[city];
go
create view MonthlyYearly_Sales as
select year(Order_Date) as yearly_Sales,month(Order_Date) as Monthly_Sales,sum(Total_Amount) as Total_Sales
from Sales
group by year(Order_Date),month(Order_Date);
select top 5*
from vw_Salesdetails
order by TotalSales desc;
go
create view gender_by_sales
as
select Gender,
sum(Total_Amount) as Total_Sales
from Data
group by Gender;