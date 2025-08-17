select * from Blinkit_data

select DISTINCT Item_Fat_Content from Blinkit_data 

update Blinkit_data
set Item_Fat_Content = 
Case 
when Item_Fat_Content In ('LF', 'low fat') then 'Low Fat'
when Item_Fat_Content In ('reg') then 'Regular'
else Item_Fat_Content
End


-- KPI (Key Performance Indicators) requirements --

select Concat(CAST(sum(sales)/1000000 as decimal(10,2)) , ' Millions') As Total_Sales_in_Millions from Blinkit_data
where Item_Fat_Content = 'Low Fat'   -- for specific 

-- postgres 
-- SELECT CAST(SUM(total_sales) / 1000000 AS numeric(10,2)) || ' Millions' 
--     AS total_sales_in_millions
-- FROM blinkit_data; 


select cast(avg(sales) as decimal(10,0)) as AVG_Sales from Blinkit_data   --it tell on avg any product can be sale for that amt

select count(*) as no_of_items from Blinkit_data
where Outlet_Establishment_Year = 2012


-- Average Rating

select cast(avg(rating) as decimal(10,2)) as AVG_Rating from Blinkit_data

select Outlet_Establishment_Year,
       CAST(sum(sales)as decimal(10,2)) as Total_sales,
	   cast(avg(sales) as decimal(10,0)) as AVG_Sales,
	   count(*) as No_of_items , 
	   cast(avg(rating) as decimal(10,2)) as AVG_Rating
from Blinkit_data
group by Outlet_Establishment_Year
order by Total_sales desc

-- Percentage of sales by outlet size

select Outlet_Size,
     cast(sum(sales) as decimal(10,2)) as Total_sales,
	 cast((sum(sales) * 100 / sum(sum(sales)) over()) as decimal(10,2)) as Sales_Percentage
from Blinkit_data
group by Outlet_Size
order by Total_sales

-- sales by outlet location
select Outlet_Location_Type,
       CAST(sum(sales)as decimal(10,2)) as Total_sales,
	   cast(avg(sales) as decimal(10,0)) as AVG_Sales,
	   count(*) as No_of_items , 
	   cast(avg(rating) as decimal(10,2)) as AVG_Rating
from Blinkit_data
where Outlet_Establishment_Year = 2022
group by Outlet_Location_Type
order by Total_sales desc


-- All metrics by outlet type
select Outlet_Type,
       CAST(sum(sales)as decimal(10,2)) as Total_sales,
	   cast(avg(sales) as decimal(10,0)) as AVG_Sales,
	   count(*) as No_of_items , 
	   cast(avg(rating) as decimal(10,2)) as AVG_Rating
from Blinkit_data
group by Outlet_Type 
order by Total_sales desc