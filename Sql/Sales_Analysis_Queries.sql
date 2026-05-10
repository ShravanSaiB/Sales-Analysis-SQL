CREATE DATABASE Sales_Project;

USE Sales_Project;

SELECT*
FROM Sales;

--- Cities.

SELECT DISTINCT City
FROM Sales;

--- Categories.

SELECT DISTINCT Category
FROM Sales;

--- Segments.

SELECT DISTINCT Segment
FROM Sales;

--- Total Sales.

SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales;

--- Avg Sales.

SELECT ROUND(AVG(Sales),2) AS Average_Sales
FROM Sales;

--- Total Orders.

SELECT COUNT(*) AS Orders_Count
FROM Sales;

--- Total Quantity Sold.

SELECT SUM(Quantity) AS Quantity
FROM Sales;

--- Total Profits.

SELECT ROUND(SUM(Profit),2) AS Profits
FROM Sales;

--- Average Discounts.

SELECT ROUND(AVG(Discount),2) AS Average_Discount
FROM Sales;

SELECT*
FROM Sales;

--- Running Total Sales By Order Date.

SELECT*, 
      ROUND(SUM(Sales)OVER(ORDER BY Order_Date),2) AS Running_Total
FROM Sales

--- Products.

--- Top 10 Products By Sales.
-- (to know Best 10 Products Sales)

SELECT TOP 10 Product_Name, 
       ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

--- Bottom 2 Products By Sales.
-- (to know bad Performing 2 Products Sales)

SELECT TOP 2 Product_Name, 
       SUM(Sales) AS Total_Sales
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Sales;

--- Quantity Sold By Products.
-- (to know quantity sold by each product)

SELECT Product_Name, 
       SUM(Quantity) AS Total_Orders
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Orders DESC;

--- TOP 10 Loss Faced By Products.
-- (to know products which have faced loss and their total loss)

SELECT Product_Name, 
       ROUND(SUM(Profit),0) AS Total_Profit
FROM Sales
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- Products with Total Sales and Total Profits.
-- (To know total sales and total profit)

SELECT Product_Name, 
       ROUND(SUM(Sales),2) AS Total_Sales, 
	   ROUND(SUM(Profit),2) AS Total_Profits
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- Loss Making Products.

SELECT Product_Name, 
       SUM(Profit) AS Total_Profit
FROM Sales
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

--- Segments.

--- Total Sales By Segments.
-- (to know total sales contribution by each segments)

SELECT Segment, 
       ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

--- Average Discounts By Segments.
-- (to know discounts of each segments)

SELECT Segment,
       ROUND(AVG(Discount),2) AS Average_Discount
FROM Sales
GROUP BY Segment;

--- Profits Made By Segments.
-- (to know the profits of each segment)

SELECT Segment, 
       ROUND(SUM(Profit),2) AS Total_Profit
FROM Sales
GROUP BY Segment
ORDER BY Total_Profit DESC;

--- City.

--- Total Sales By City.
-- (to know high and low performing city by sales)

SELECT City, 
       ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales
GROUP BY City
ORDER BY Total_Sales DESC;

--- Total Quantity Sold By City.
-- (to know quantity of product ordered by each city)

SELECT City, 
       SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY City
ORDER BY Total_Quantity DESC;

--- Total Orders Placed By City.
-- (to know count of orders place by each city)

SELECT City, 
       COUNT(Order_ID) AS Orders_Placed
FROM Sales
GROUP BY City
ORDER BY Orders_Placed DESC;

--- Top 5 Profits By City.
-- (to know top 5 city which have made profits)

SELECT TOP 5 City, 
       ROUND(SUM(Profit),2) AS Total_Profits
FROM Sales
GROUP BY City
ORDER BY Total_Profits DESC;

--- Top 3 Customers By City
-- (to know top 3 customers in each city)

SELECT*
FROM (
      SELECT City,
	         Customer_Name, 
	         ROUND(SUM(Sales),2) AS Total_Sales, 
			 RANK()OVER(PARTITION BY City ORDER BY SUM(Sales) DESC) AS City_Rank
	  FROM Sales
	  GROUP BY City,
	           Customer_Name
	  ) AS Table_1
WHERE City_Rank <= 3;

--- Category.

--- Total Sales By Category.
-- (to know how category in total sales)

SELECT Category, 
       ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales
GROUP BY Category
ORDER BY Total_Sales DESC;

--- Total Quantity Sold By Category.
-- (to know which category has highest quantity sales)

SELECT Category, 
       SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Category
ORDER BY Total_Quantity DESC;

--- Highest Profits By Category.
-- (to know profits made by each category)

SELECT Category, 
       ROUND(SUM(Profit),2) AS Total_Profits
FROM Sales
GROUP BY Category
order by Total_Profits DESC;

--- Average Discounts By Category.
-- (to know average discounts delivered by each category)

SELECT Category, 
       ROUND(AVG(Discount),2) AS Average_Discount
FROM Sales
GROUP BY Category
ORDER BY Average_Discount DESC;

-- Sales Contribution percentage by Category.
-- (To know Sales contribution percentage by each category)

SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales,
	   ROUND((SUM(Sales)*100/(SELECT SUM(Sales) FROM Sales)),2)AS Sales_Contribution_Percentage
FROM Sales
GROUP BY Category
ORDER BY Sales_Contribution_Percentage DESC;

--- Segment By Totaal Sales and Avg Discount.
-- (to know the discount has affected the segment sales or not)

SELECT Segment, ROUND(SUM(Sales),2) AS Total_Sales, ROUND(AVG(Discount),2) AS Average_Discount
FROM Sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

--- Average Profit Per Order.
-- (to know average profits made from each order)

SELECT COUNT(Order_ID) AS Total_Orders,
       ROUND(AVG(Profit),2) AS Avg_Profit_Per_Order
FROM Sales;

--- Top 10 Purchased(in Quantity) Customers.
-- (to know customers who have purchased more in terms of quantity)

SELECT TOP 10 Customer_Name, 
       SUM(Quantity) as Total_Quantity
FROM Sales
GROUP BY Customer_Name
ORDER BY Total_Quantity DESC;

SELECT*
FROM Sales;

--- Month On Month Sales.
-- (to know monthly trend analysis)

SELECT FORMAT(Order_Date,'MM') AS Month_No, 
       YEAR(Order_Date)AS Years, 
	   FORMAT(Order_Date,'MMMM') AS Months, 
	   ROUND(Sum(Sales),2) AS Total_Sales
FROM Sales
GROUP BY YEAR(Order_Date), 
         FORMAT(Order_Date,'MM'), 
         FORMAT(Order_Date,'MMMM')
ORDER BY Month_No;

--- Category Wise Yearly Sales.
-- (to know categories which have highest orders in each year)

SELECT YEAR(Order_Date)AS Years, 
	   Category,
	   COUNT(Order_ID) AS Orders
FROM Sales
GROUP BY YEAR(Order_Date), 
         Category
ORDER BY Category;

--- Customers Greater Than Average Sales.
-- (to know customers who have spent more than average sales)

SELECT Customer_Name, 
       Sales
FROM Sales
WHERE Sales > (
               SELECT AVG(Sales)
			   FROM Sales
			   );

--- Ranking City By Sales.
-- (Rankings have given on basis of total sales)

SELECT City, 
       ROUND(SUM(Sales),2) AS Total_Sales, 
	   RANK()OVER(ORDER BY SUM(Sales) DESC) AS Rank
FROM Sales
GROUP BY City;

--- Year On Year Growth Percentage.
-- (to know growth of total sales is increasing or decreasing in percentage)

SELECT YEAR(Order_Date) AS Years, 
       ROUND(SUM(Sales),2) AS Total_Sales, 
	   COALESCE(ROUND((SUM(Sales)-LAG(SUM(Sales))OVER(ORDER BY YEAR(Order_Date)))/LAG(SUM(Sales))OVER(ORDER BY YEAR(Order_Date))*100,2),0) AS Year_On_Year_Growth_Percent
FROM Sales
GROUP BY YEAR(Order_Date);

-- Growth Percentage: In 2024 Recorded Toatl Sales is ₹ 16,32,210.
--                    In 2025 Sales has increased by 51.89% with ₹ 24,79,119.
--                    In 2026 Sales has decreased by 61.41% with ₹ 8,82,298.

-- Profit Trend
-- (inserted a column to know if profit is in positive or negative)

SELECT *, (CASE WHEN Profit >= 0 
           THEN 'Positive' 
		   ELSE 'Negative'  
		   END) AS Profit_Trend
FROM Sales;

-- Quantity 

SELECT*,(CASE WHEN Quantity > 7 
         THEN 'High' 
		 WHEN Quantity > 1 
		 THEN 'Medium' 
		 ELSE 'Low' 
		 END) AS Quantity_Trend
FROM Sales;

--- Delivery Importance.
-- (to know how many days has taken to deliver a order)

SELECT Order_ID, 
       DATEDIFF(DAY,Order_Date,Ship_Date) as Delivered_Days
FROM Sales;

-- (to know cities which have delivered most orders within 2 days)

SELECT City, 
       COUNT(Order_ID) AS Order_Count, 
	   ROUND(SUM(Sales),2) AS Total_Sales
FROM Sales
WHERE DATEDIFF(DAY,Order_Date,Ship_Date) <=2
GROUP BY City
ORDER BY Order_Count DESC;