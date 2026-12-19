-- AdventureWorks: aggregate functions, GROUP BY and HAVING
-- ICE_ch2_part_2

-- 1.  Display count of all rows as CountOfRows, maximum of TotalDue as
-- MaxTotal, minimum of TotalDue as MinTotal, sum of total TotalDue as
-- SumOfTotal, and average of TotalDue as AvgTotal.

SELECT COUNT(*) AS CountOfRows,
MAX(TotalDue) AS MaxTotal,
MIN(TotalDue) AS MinTotal,
SUM(TotalDue) AS SumOfTotal,
AVG(TotalDue) AS AvgTotal
FROM Adventureworks.Sales.SalesOrderHeader;

-- 2.  Display count of all rows as CountOfRows, count of Colors as
-- CountOfColor, and count of unique Colors as CountOfDistinctColor in
-- Production.Product table.

SELECT COUNT(*) AS CountOfRows,
COUNT(Color) AS CountOfColor,
COUNT(DISTINCT Color) AS CountOfDistinctColor
FROM Adventureworks.Production.Product;

-- 3.  Display CustomerID, the number of sales order headers (i.e., all
-- data rows) for each customer (i.e., by CustomerID) as
-- NumberOfSalesOrderHeaders (c.f., Group By required).

SELECT CustomerID,
COUNT(*) AS NumberOfSalesOrderHeaders
FROM Adventureworks.Sales.SalesOrderHeader
GROUP BY CustomerID;

-- 4.  Display CustomerID, sum of TotalDue for each customer (i.e., by
-- CustomerID) as TotalPerCustomers (c.f., Group By required).

SELECT CustomerID,
SUM(TotalDue) AS TotalPerCustomers
FROM Adventureworks.Sales.SalesOrderHeader
GROUP BY CustomerID;

-- 5.  Display CustomerID, average of TotalDue for each customer (i.e., by
-- CustomerID) as AveragePerCustomer (c.f., Group BY required).

SELECT CustomerID,
AVG(TotalDue) AS AveragePerCustomer
FROM Adventureworks.Sales.SalesOrderHeader
GROUP BY CustomerID;

-- 6.  Display CustomerID, sum of TotalDue for each customer (i.e., by
-- CustomerID) whose TerritoryID is larger than 6 as
-- CustomerPerTerritory (c.f., Group BY required).

SELECT CustomerID,
SUM(TotalDue) AS CustomerPerTerritory
FROM Adventureworks.Sales.SalesOrderHeader
WHERE TerritoryID > 6
GROUP BY CustomerID;

-- 7.  Display CustomerID, sum of TotalDue for each customer (i.e., by
-- CustomerID) whose TotalDue is greater than 5000 as CustomerGT5000
-- (c.f., Group BY required).

SELECT CustomerID,
SUM(TotalDue) AS CustomerGT5000
FROM Adventureworks.Sales.SalesOrderHeader
GROUP BY CustomerID
HAVING SUM(TotalDue) > 5000;

-- 8.  Display CustomerID, sum of TotalDue as TotalPerCustomer and number
-- of transactions for each customer as NumberOfTransactions (i.e., by
-- CustomerID) with at least 10 transactions,  (c.f., Group BY
-- required).

SELECT CustomerID,
SUM(TotalDue) AS TotalPerCustomer,
COUNT(*) AS NumberOfTransactions
FROM Adventureworks.Sales.SalesOrderHeader
GROUP BY CustomerID
HAVING COUNT(*) >= 10;
