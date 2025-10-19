CREATE DATABASE PRACTICE;
USE PRACTICE;
CREATE TABLE sales_dataset(
Transaction_ID  INT PRIMARY KEY,
 Date DATE ,
 Customer_ID VARCHAR(50),
 Gender VARCHAR(20),
 Age INT,
 Product_Categary VARCHAR(50),
 Quantity INT,
 Price_per_Unit INT,
 Total_Amount INT
 );
 SELECT*FROM sales_dataset;
-- Total Sales By Product_Categary
 SELECT Product_Categary, sum(Quantity*Price_Per_Unit) AS Total_Sales
 FROM sales_dataset
 GROUP BY Product_Categary
 ORDER BY Total_Sales DESC;
 -- AVG Purchase By Gender
 SELECT Gender, AVG(Total_Amount) AS AVG_Purchase
 FROM sales_dataset 
 GROUP BY Gender;
 -- Total Sales by Gender
 SELECT Gender, SUM(Total_Amount) AS Total_Sales
 FROM sales_dataset
 GROUP BY Gender;
 -- Top 5 Customer by Spending
	 SELECT Customer_Id , SUM(Total_Amount) AS Total_spent
	 FROM Sales_dataset
	 GROUP BY Customer_ID
	 ORDER BY Total_Spent desc
	 LIMIT 5;
-- Diffrent Product
SELECT DISTINCT Product_categary
FROM sales_dataset;
-- Top 5 Product
SELECT Product_categary
FROM sales_dataset
ORDER BY Product_categary
LIMIT 5;
-- Max order by customers
SELECT Customer_id,
max(Total_amount) AS max_amount 
FROM sales_dataset
GROUP BY Customer_id;
-- TOP 3 CUSTOMER IDS BY SALES
SELECT Customer_id,
max(Total_Amount) AS Max_Amount
FROM sales_dataset
GROUP BY Customer_ID
ORDER BY Customer_ID ASC
LIMIT 3;
-- MIN Order by Amount
SELECT 
min(Total_Amount) AS Min_Amount
FROM sales_dataset;
-- MAX Ordrs by Amount
SELECT 
max(Total_Amount)AS Max_Amount
FROM sales_Dataset;
-- Customers Vise Total Spending
SELECT Customer_ID,
sum(Total_Amount) AS Total_Spending
FROM sales_dataset
GROUP BY Customer_ID; 
-- Customers Spending Amount More then 750
SELECT Customer_ID,Total_Amount
FROM sales_dataset
WHERE Total_Amount > 750;
--  IN WHICH AGE PEOPLE BOUGHT WHICH ITEM 
SELECT Age,Product_Categary
FROM sales_dataset
WHERE Age > 20
GROUP BY Age,Product_Categary
ORDER BY Age ASC;
-- percentage by age 
SELECT 
  CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
  END AS age_group,
  
  SUM(Total_Amount) AS total_purchase,
  (SUM(Total_Amount) * 100.0 / (SELECT SUM(Total_Amount) FROM sales_dataset)) AS percentage_share
FROM sales_dataset
GROUP BY age;
