SELECT * FROM BlinkIT_Grocery_Data

SELECT COUNT(*) AS "TOTAL ROWS" FROM BlinkIT_Grocery_Data




UPDATE BlinkIT_Grocery_Data
SET Item_Fat_Content=
CASE
WHEN Item_Fat_Content IN('LF','low fat') then 'Low Fat'
when Item_Fat_Content='reg' then 'Regular'
else Item_Fat_Content
end



select DISTINCT Item_Fat_Content FROM BlinkIT_Grocery_Data

SELECT SUM(Sales) as Total_Sales from BlinkIT_Grocery_Data



SELECT CAST(SUM(Sales)/1000000 AS DECIMAL (10,2))AS Total_Sales_Million from BlinkIT_Grocery_Data


SELECT CAST(AVG(Sales) AS INT) AS Avg_Sales from BlinkIT_Grocery_Data


SELECT COUNT(*) AS NO_OF_ORDERS FROM BlinkIT_Grocery_Data


SELECT CAST(AVG(Rating) AS decimal(10,1)) AS Avg_Rating  from BlinkIT_Grocery_Data


'Sales by FAT content'


SELECT Item_Fat_Content,CAST(SUM(Sales) as decimal(10,2)) as Total_Sales from BlinkIT_Grocery_Data group by Item_Fat_Content


'Sales by  Item_Type'


SELECT Item_Type,CAST(SUM(Sales) as decimal(10,2)) as Total_Sales from BlinkIT_Grocery_Data group by Item_Type order by Total_Sales Desc


'Fat Content by Outlet for Total Sales'


SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM BlinkIT_Grocery_Data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;


' Total Sales by Outlet Establishment'



SELECT Outlet_Establishment_Year, CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year


'Percentage of Sales by Outlet Size'


SELECT 
    Outlet_Size, 
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;



'Sales by Outlet Location'


SELECT Outlet_Location_Type, CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC


'All Metrics by Outlet Type:'



SELECT Outlet_Type, 
CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC