CREATE DATABASE MILANO_PASTA
-----------------------------
USE MILANO_PASTA

SELECT *
FROM Sales_Raw

SELECT DISTINCT(COUNT (*)) NO_DUB , COUNT(*) YES_DUB
FROM Sales_Raw

SELECT Order_ID
FROM Sales_Raw
WHERE Order_ID IS NULL

SELECT DISTINCT(COUNT(Order_ID)) , COUNT(Order_ID)
FROM Sales_Raw

SELECT Order_Date
FROM Sales_Raw
WHERE Order_Date IS NULL

SELECT Order_Date
FROM Sales_Raw

--------------------- 1
SELECT Order_Date
FROM Sales_Raw
WHERE Order_Date LIKE '%-%' AND  LEN(Order_Date) = 10

SELECT TRIM(LEFT(Order_Date , 4)) AS YEAR ,  TRIM(SUBSTRING(Order_Date,6,2)) AS MONTH , TRIM(RIGHT(Order_Date , 2)) AS DAY
FROM Sales_Raw
WHERE Order_Date LIKE '%-%' AND LEN(Order_Date) = 10


------------------ 2
SELECT Order_Date
FROM Sales_Raw
WHERE Order_Date LIKE '%-%' AND  LEN(Order_Date) != 10

SELECT  '20' + TRIM(RIGHT(Order_Date , 2))  AS YEAR , TRIM(SUBSTRING(Order_Date,4,2)) AS MONTH , TRIM(LEFT(Order_Date , 2)) AS DAY
FROM Sales_Raw
WHERE Order_Date LIKE '%-%' AND  LEN(Order_Date) != 10


------------------ 3
SELECT Order_Date
FROM Sales_Raw
WHERE Order_Date LIKE '%/%' AND  LEN(Order_Date) = 10

SELECT TRIM(RIGHT(Order_Date , 4)) AS YEAR , TRIM(SUBSTRING(Order_Date,4,2)) AS MONTH , TRIM(LEFT(Order_Date ,  2)) AS DAY
FROM Sales_Raw
WHERE Order_Date LIKE '%/%' AND  LEN(Order_Date) = 10

------------------ 4
SELECT Order_Date
FROM Sales_Raw
WHERE Order_Date NOT LIKE '%/%' AND Order_Date NOT LIKE '%-%'

SELECT TRIM(RIGHT(Order_Date , 4)) AS YEAR , MONTH(Order_Date) AS MONTH , TRIM(SUBSTRING(Order_Date,5,2)) AS DAY
FROM Sales_Raw
WHERE Order_Date NOT LIKE '%/%' AND Order_Date NOT LIKE '%-%'
------------------

ALTER TABLE Sales_Raw ADD Order_Date_Clean VARCHAR(20)

UPDATE Sales_Raw
SET Order_Date_Clean = CAST(LEFT(Order_Date , 4)AS VARCHAR(4)) + '-' + (SUBSTRING(Order_Date,6,2)) + '-' + CAST(RIGHT(Order_Date , 2)AS VARCHAR(4))
WHERE Order_Date LIKE '%-%' AND LEN(Order_Date) = 10

UPDATE Sales_Raw
SET Order_Date_Clean = '20' + (RIGHT(Order_Date , 2)) + '-' + (SUBSTRING(Order_Date,4,2)) + '-' + (LEFT(Order_Date , 2))
WHERE Order_Date LIKE '%-%' AND  LEN(Order_Date) != 10

UPDATE Sales_Raw
SET Order_Date_Clean = (RIGHT(Order_Date , 4)) + '-' + (SUBSTRING(Order_Date,4,2)) + '-' + (LEFT(Order_Date ,  2)) 
WHERE Order_Date LIKE '%/%' AND  LEN(Order_Date) = 10

UPDATE Sales_Raw
SET Order_Date_Clean = (RIGHT(Order_Date , 4)) + '-' + CAST(MONTH(Order_Date) AS VARCHAR(15)) + '-' + (SUBSTRING(Order_Date,5,2))
WHERE Order_Date NOT LIKE '%/%' AND Order_Date NOT LIKE '%-%'

--------------------

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_ID IS NULL

SELECT  DISTINCT(COUNT(Customer_ID)) , Customer_ID
FROM Sales_Raw
GROUP BY Customer_ID

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_Name = 'SEOUDI TRADING 162'

UPDATE OLD
SET OLD.Customer_ID = NEW.Customer_ID
FROM Sales_Raw OLD 
RIGHT JOIN Sales_Raw NEW
ON OLD.Customer_Name = NEW.Customer_Name
WHERE OLD.Customer_ID IS NULL

SELECT Customer_Name
FROM Sales_Raw
GROUP BY Customer_Name
ORDER BY Customer_Name ASC

SELECT 
	LEN(Customer_Name) AS Len_Name_Before_Trim  , 
	LEN(TRIM(Customer_Name)) AS Len_Name_After_Trim 
FROM Sales_Raw
GROUP BY Customer_Name
HAVING LEN(Customer_Name) > LEN(TRIM(Customer_Name))

UPDATE Sales_Raw
SET Customer_Name = UPPER(Customer_Name)

SELECT Customer_ID , Customer_Name , Customer_Phone , Customer_Region 
FROM Sales_Raw
WHERE Customer_ID IS NULL

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_Phone = '01548417563'

UPDATE Sales_Raw
SET Customer_ID = 'CUST-168'
WHERE Customer_Phone = '01548417563'

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_Phone = '01516893514'

UPDATE Sales_Raw
SET Customer_ID = 'CUST-084'
WHERE Customer_Phone = '01516893514'

---------------------------------

SELECT *
FROM Sales_Raw

SELECT Product
FROM Sales_Raw
WHERE Product IS NULL

SELECT Product
FROM Sales_Raw
GROUP BY Product
ORDER BY Product DESC

UPDATE Sales_Raw
SET Product = 'Spaghetti 1kg'
WHERE Product = 'Spagetti 400g'

SELECT 
	LEN(Product) AS Len_Product_Before_Trim  , 
	LEN(TRIM(Product)) AS Len_Product_After_Trim 
FROM Sales_Raw
GROUP BY Product
HAVING LEN(Product) > LEN(TRIM(Product))

SELECT Category
FROM Sales_Raw
WHERE Category IS NULL


SELECT Category
FROM Sales_Raw
GROUP BY Category
ORDER BY Category DESC

SELECT 
	LEN(Category) AS Len_Category_Before_Trim  , 
	LEN(TRIM(Category)) AS Len_Category_After_Trim 
FROM Sales_Raw
GROUP BY Category
HAVING LEN(Category) > LEN(TRIM(Category))

----------------------


SELECT *
FROM Sales_Raw

SELECT Channel
FROM Sales_Raw
WHERE Channel IS NULL


SELECT Channel
FROM Sales_Raw
GROUP BY Channel
ORDER BY Channel DESC

SELECT 
	LEN(Category) AS Len_Category_Before_Trim  , 
	LEN(TRIM(Category)) AS Len_Category_After_Trim 
FROM Sales_Raw
GROUP BY Category
HAVING LEN(Category) > LEN(TRIM(Category))

UPDATE Sales_Raw
SET Channel = 'Whole Saler' 
WHERE Channel = 'Wholesaler'

UPDATE Sales_Raw
SET Channel = 'Supermarket' 
WHERE Channel = 'super market'

SELECT Customer_ID , Channel
FROM Sales_Raw
WHERE Channel IS NULL

SELECT TOP 1 COUNT(Channel) AS Total_Channel , Channel 
FROM Sales_Raw
GROUP BY Channel
ORDER BY Total_Channel DESC

UPDATE Sales_Raw
SET Channel = 'Supermarket'
WHERE Channel IS NULL
 
--------------------------

SELECT *
FROM Sales_Raw


SELECT Region
FROM Sales_Raw
WHERE Region IS NULL

SELECT Region
FROM Sales_Raw
GROUP BY Region

UPDATE Sales_Raw
SET Region = 'Alexandria'
WHERE Region = 'Alex'

UPDATE Sales_Raw
SET Region = UPPER(Region)

SELECT Customer_ID ,Region , Customer_Region
FROM Sales_Raw
WHERE Region IS NULL

SELECT TOP 1 COUNT(Region) Total_Region , Region
FROM Sales_Raw
GROUP BY Region
ORDER BY Total_Region DESC

UPDATE Sales_Raw
SET Region = 'GIZA'
WHERE Region IS NULL

----------------------

SELECT *
FROM Sales_Raw

SELECT City
FROM Sales_Raw
WHERE City IS NULL

SELECT City
FROM Sales_Raw
GROUP BY City
-------------------

SELECT *
FROM Sales_Raw

SELECT Sales_Rep
FROM Sales_Raw
WHERE Sales_Rep IS NULL

SELECT Sales_Rep
FROM Sales_Raw
GROUP BY Sales_Rep

SELECT  Customer_ID,Sales_Rep , Region
FROM Sales_Raw
WHERE Customer_ID = 'CUST-057'

SELECT COUNT(Sales_Rep) Total_Rep , Sales_Rep
FROM Sales_Raw
GROUP BY Sales_Rep
ORDER BY Total_Rep DESC

UPDATE Sales_Raw
SET Sales_Rep = 'Hany Gamal'
WHERE Sales_Rep IS NULL

---------------------------

SELECT *
FROM Sales_Raw

SELECT Payment_Terms
FROM Sales_Raw
GROUP BY Payment_Terms

SELECT Payment_Terms
FROM Sales_Raw
WHERE Payment_Terms IS NULL

---------------------

SELECT *
FROM Sales_Raw

SELECT Customer_Name
FROM Sales_Raw
GROUP BY Customer_Name

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_Name IS NULL

UPDATE OLD
SET OLD.Customer_Name = NEW.Customer_Name
FROM Sales_Raw OLD 
RIGHT JOIN Sales_Raw NEW
ON OLD.Customer_ID = NEW.Customer_ID
WHERE OLD.Customer_Name IS NULL

SELECT Customer_ID , Customer_Name
FROM Sales_Raw
WHERE Customer_ID = 'CUST-003' 

UPDATE Sales_Raw
SET Customer_Name = 'KHEIR ZAMAN MARKET 166'
WHERE Customer_ID = 'CUST-166'

UPDATE Sales_Raw
SET Customer_Name = 'EL NOUR CO. 003'
WHERE Customer_ID = 'CUST-003'

-----------------------

SELECT *
FROM Sales_Raw

SELECT Customer_Type
FROM Sales_Raw
GROUP BY Customer_Type

SELECT Customer_ID , Customer_Type
FROM Sales_Raw
WHERE Customer_Type IS NULL

---------------------

SELECT *
FROM Sales_Raw

SELECT Customer_Segment
FROM Sales_Raw
GROUP BY Customer_Segment

SELECT Customer_ID , Customer_Segment
FROM Sales_Raw
WHERE Customer_Segment IS NULL


SELECT Customer_ID , Customer_Segment
FROM Sales_Raw
WHERE Customer_ID = 'CUST-100'

UPDATE OLD
SET OLD.Customer_Segment = NEW.Customer_Segment
FROM Sales_Raw OLD 
RIGHT JOIN Sales_Raw NEW
ON OLD.Customer_ID = NEW.Customer_ID
WHERE OLD.Customer_Segment IS NULL

-----------------------------------------

SELECT *
FROM Sales_Raw

SELECT Branch_Name
FROM Sales_Raw
GROUP BY Branch_Name

SELECT Branch_Address , Branch_Name
FROM Sales_Raw
WHERE Branch_Name IS NULL

UPDATE OLD
SET OLD.Branch_Name = NEW.Branch_Name
FROM Sales_Raw OLD 
RIGHT JOIN Sales_Raw NEW
ON OLD.Branch_Address = NEW.Branch_Address
WHERE OLD.Branch_Name IS NULL

---------------------

SELECT *
FROM Sales_Raw

SELECT Branch_Address
FROM Sales_Raw
GROUP BY Branch_Address

SELECT Branch_Name , Branch_Address
FROM Sales_Raw
WHERE Branch_Address IS NULL

UPDATE OLD
SET OLD.Branch_Address = NEW.Branch_Address
FROM Sales_Raw OLD 
RIGHT JOIN Sales_Raw NEW
ON OLD.Branch_Name = NEW.Branch_Name
WHERE OLD.Branch_Address IS NULL

------------------

SELECT *
FROM Sales_Raw

SELECT Customer_Region
FROM Sales_Raw
GROUP BY Customer_Region

SELECT Customer_ID , Customer_Region
FROM Sales_Raw
WHERE Customer_Region IS NULL

--------------
SELECT Customer_Since
FROM Sales_Raw
GROUP BY Customer_Since

SELECT  Customer_Since
FROM Sales_Raw
WHERE Customer_Since IS NULL

-------------

SELECT Account_Manager
FROM Sales_Raw
WHERE Account_Manager IS NULL

SELECT Account_Manager
FROM Sales_Raw
GROUP BY Account_Manager

-----------------
SELECT Quantity
FROM Sales_Raw
WHERE Quantity IS NULL


SELECT MAX(Quantity) AS MAX_QTY , MIN(Quantity) AS MIN_QTY , AVG(Quantity) AS AVG_QTY
FROM Sales_Raw


SELECT Quantity , Unit_Price , Discount_Pct , Sales_Amount , Cost
FROM Sales_Raw
WHERE Unit_Price IS NULL

UPDATE Sales_Raw
SET Unit_Price = Sales_Amount / Quantity
WHERE Unit_Price IS NULL AND Discount_Pct = 0


UPDATE Sales_Raw
SET Unit_Price = 10 
WHERE Quantity = 6 AND Unit_Price IS NULL AND Discount_Pct = 0 AND Sales_Amount IS NULL

UPDATE Sales_Raw
SET Unit_Price = ABS(Unit_Price)

UPDATE Sales_Raw
SET Quantity = ABS(Quantity)

SELECT Quantity , Unit_Price , Discount_Pct , Sales_Amount , Cost , Sales_Amount * Discount_Pct
FROM Sales_Raw
WHERE Quantity BETWEEN 5000 AND 20000

UPDATE Sales_Raw
SET Quantity = Sales_Amount / Unit_Price
WHERE Quantity BETWEEN 5000 AND 20000
AND Discount_Pct = 0 


SELECT Discount_Pct
FROM Sales_Raw
GROUP BY Discount_Pct

UPDATE Sales_Raw
SET Discount_Pct = ABS(Discount_Pct)

UPDATE Sales_Raw
SET Discount_Pct = 15
WHERE Discount_Pct = 150

UPDATE Sales_Raw
SET Discount_Pct = 10 
WHERE Discount_Pct = 999

UPDATE Sales_Raw
SET Discount_Pct = 10
WHERE Discount_Pct IS NULL

UPDATE Sales_Raw
SET Discount_Pct = CASE WHEN Discount_Pct = 5 THEN 0.05 WHEN Discount_Pct = 10 THEN 0.10 WHEN Discount_Pct = 15 THEN 0.15 ELSE 0 END

SELECT Quantity , Unit_Price , Discount_Pct , Sales_Amount , Cost 
FROM Sales_Raw
WHERE Quantity BETWEEN 5000 AND 20000

UPDATE Sales_Raw
SET Sales_Amount = Sales_Amount + (Sales_Amount * Discount_Pct)
WHERE Quantity BETWEEN 5000 AND 20000

UPDATE Sales_Raw
SET Quantity = Sales_Amount / Unit_Price
WHERE Quantity BETWEEN 5000 AND 20000

UPDATE Sales_Raw
SET Sales_Amount = Sales_Amount + (Sales_Amount * Discount_Pct)
WHERE Unit_Price IS NULL 

UPDATE Sales_Raw 
SET Unit_Price = Sales_Amount / Quantity
WHERE Unit_Price IS NULL


SELECT MIN(Unit_Price) , MAX(Unit_Price) , AVG(Unit_Price)
FROM Sales_Raw

UPDATE Sales_Raw
SET Unit_Price = 15.5
WHERE Unit_Price = 0

SELECT Quantity , Unit_Price , Discount_Pct , Sales_Amount , Cost , Sales_Amount * Discount_Pct
FROM Sales_Raw
WHERE Cost IS NULL

SELECT MIN(Cost) , MAX(Cost) , AVG(Cost)
FROM Sales_Raw

UPDATE Sales_Raw
SET Cost = 169
WHERE Cost IS NULL

UPDATE Sales_Raw
SET Cost = Cost / Quantity

---------
SELECT 
	Order_ID ,
	Order_Date_Clean AS Order_Date ,
	Customer_ID ,
	Customer_Name ,
	Customer_Type ,
	Customer_Segment ,
	Customer_Region ,
	Customer_Since ,
	Sales_Rep ,
	Region AS Order_Region ,
	City AS Order_City ,
	Branch_Name ,
	Branch_Address ,
	Account_Manager ,
	Channel ,
	Payment_Terms ,
	Product ,
	Category ,
	Quantity ,
	Unit_Price ,
	Discount_Pct ,
	Cost AS Unit_Cost
INTO Milano_Clean
FROM Sales_Raw

SELECT *
FROM Milano_Clean

