SELECT *
FROM Milano_Clean

SELECT DISTINCT		
	Customer_ID ,
	Customer_Name ,
	Customer_Type ,
	Customer_Segment ,
	Customer_Region ,
	Customer_Since
	INTO [DIM Customer]
FROM Milano_Clean

SELECT DISTINCT
	Sales_Rep
	INTO [DIM Sales Person]
FROM Milano_Clean

ALTER TABLE [DIM Sales Person] ADD Sales_Rep_ID INT IDENTITY

SELECT DISTINCT
	Order_City , 
	Order_Region
	INTO [DIM Order City]
FROM Milano_Clean

ALTER TABLE [DIM Order City] ADD Order_City_ID INT IDENTITY

SELECT DISTINCT
	Branch_Name 
	INTO [DIM Branch Name]
FROM Milano_Clean

ALTER TABLE [DIM Branch Name] ADD Branch_ID INT IDENTITY

SELECT DISTINCT
	Account_Manager
	INTO [DIM Account Manager]
FROM Milano_Clean

ALTER TABLE [DIM Account Manager] ADD Manager_ID INT IDENTITY

SELECT DISTINCT
	Channel
	INTO [DIM Channel]
FROM Milano_Clean

ALTER TABLE [DIM Channel] ADD Channel_ID INT IDENTITY


SELECT DISTINCT
	Payment_Terms
	INTO [DIM Payment]
FROM Milano_Clean

ALTER TABLE [DIM Payment] ADD Payment_ID INT IDENTITY


SELECT DISTINCT
	Product
	INTO [DIM Product]
FROM Milano_Clean

ALTER TABLE [DIM Product] ADD Product_ID INT IDENTITY


SELECT DISTINCT
	Category
	INTO [DIM Category]
FROM Milano_Clean

ALTER TABLE [DIM Category] ADD Category_ID INT IDENTITY

SELECT DISTINCT
	Order_Date ,
	YEAR(Order_Date) AS Year ,
	MONTH(Order_Date) AS Month ,
	DAY(Order_Date) AS Day ,
	DATENAME(DAY,Order_Date) AS Day_Name ,
	DATENAME(MONTH,Order_Date) AS Month_Name
	INTO [DIM Date]
FROM Milano_Clean

ALTER TABLE [DIM Date] ADD Date_ID INT IDENTITY



SELECT 
	M.Order_ID ,
	M.Customer_ID ,
	DS.Sales_Rep_ID ,
	DO.Order_City_ID ,
	DB.Branch_ID ,
	DA.Manager_ID ,
	DC.Channel_ID ,
	DP.Payment_ID ,
	DPRO.Product_ID ,
	DCAT.Category_ID ,
	DD.Date_ID ,
	M.Quantity ,
	M.Unit_Cost ,
	M.Unit_Price ,
	M.Discount_Pct
	INTO FACT
FROM Milano_Clean M
JOIN [DIM Sales Person] DS
ON M.Sales_Rep = DS.Sales_Rep
JOIN [DIM Order City] DO
ON M.Order_Region = DO.Order_Region
AND M.Order_City = DO.Order_City
JOIN [DIM Branch Name] DB
ON M.Branch_Name = DB.Branch_Name
JOIN [DIM Account Manager] DA
ON M.Account_Manager = DA.Account_Manager
JOIN [DIM Channel] DC
ON M.Channel = DC.Channel
JOIN [DIM Payment] DP
ON M.Payment_Terms = DP.Payment_Terms
JOIN [DIM Product] DPRO
ON M.Product = DPRO.Product
JOIN [DIM Category] DCAT
ON M.Category = DCAT.Category
JOIN [DIM Date] DD
ON M.Order_Date = DD.Order_Date


