Select * From pizza_sales;

Select Sum(total_price) As Total_Revenue
From pizza_sales;

Select Sum(total_price) / count(distinct order_id) As Avg_Orders
From pizza_sales;

Select Sum(quantity) As Total_Quantity
From pizza_sales;

Select Count(Distinct order_id) As Total_Unique_Orders
From pizza_sales;

Select Cast(CAST (Sum(quantity) AS decimal(10,2)) / 
CAST(count(distinct order_id) AS decimal(10,2))AS decimal(10,2)) As Avg_Orders
From pizza_sales;

Select DATENAME(DW, order_date) As Order_Day ,
Count(Distinct Order_id) As Total_orders
From pizza_sales
group by DATENAME(DW, order_date);

Select DATENAME(MONTH, order_date) As Month_Name ,
Count(Distinct Order_id) As Monthely_orders
From pizza_sales
group by DATENAME(MONTH, order_date)
order by Monthely_orders Desc;

Select Pizza_category,Sum(Total_price) AS Total_Sales,
Sum(Total_price) * 100 / 
(Select sum(total_price) 
From pizza_sales)
from pizza_sales
Where MONTH(order_date) = 1
group by pizza_category;

Select pizza_size,CAST(Sum(Total_price)AS decimal(10,2)) AS Total_Sales,
CAST(Sum(Total_price) * 100 / 
(Select sum(total_price) 
From pizza_sales Where datepart(QUARTER,order_date) = 1) AS decimal(10,2)) As PCT
from pizza_sales
Where datepart(QUARTER,order_date) = 1
group by pizza_size
order by PCT desc;

Select Top 5 pizza_name,
sum(Total_price) As Total_revenue
From pizza_sales
group By pizza_name
order by Total_revenue asc;

Select Top 5 pizza_name,
sum(quantity) As Total_Quantity
From pizza_sales
group By pizza_name
order by Total_Quantity asc;

Select Top 5 pizza_name,
count(distinct order_id) As Total_Order
From pizza_sales
group By pizza_name
order by Total_Order asc;