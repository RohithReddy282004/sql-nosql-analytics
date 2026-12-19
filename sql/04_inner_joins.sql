-- AdventureWorks: multi-table INNER JOINs
-- INNER JOIN [database: AdventureWorks]

-- 1. From Sales.SalesOrderDetail, display SalesOrderID and
-- SalesOrderDetailID and from Sales.Specialoffer, display SpecialOfferID
-- and DiscountPct. Please use SpecialOfferID as the matching ID and use
-- INNER Join. In the output table, please display the data rows that have
-- OrderQty larger than 9.

SELECT
sod.SalesOrderID,
sod.SalesOrderDetailID,
so.SpecialOfferID,
so.DiscountPct
FROM Sales.SalesOrderDetail sod INNER JOIN Sales.SpecialOffer so
ON sod.SpecialOfferID = so.SpecialOfferID WHERE sod.OrderQty > 9;

-- 2. Show all the columns in Sales.SalesOrderHeader and Name and
-- CountryRegionCode in Sales.SalesTerritory [database: AdventureWorks].
-- Please use TerritoryID as the matching ID and use INNER Join.

SELECT
soh.*, st.Name AS TerritoryName,
st.CountryRegionCode
FROM Sales.SalesOrderHeader soh INNER JOIN Sales.SalesTerritory st
ON soh.TerritoryID = st.TerritoryID

-- 3. From HumanResources.Employee, display BusinessEntityID and BirthDate,
-- and from Person.EmailAddress, display EmailAddress. Please use
-- BusinessEntityID as the matching ID and use INNER Join.

SELECT
e.BusinessEntityID,
e.BirthDate,
ea.EmailAddress
FROM HumanResources.Employee e INNER JOIN Person.EmailAddress ea
ON e.BusinessEntityID = ea.BusinessEntityID;

-- 4. From Production.Product , display ProductID, Name as ProductName, and
-- from Sales.SalesOrderDetail, display OrderQty, UnitPrice, and LineTotal.
-- Please use ProductID as the matching ID and use INNER JOIN.

SELECT
p.ProductID,
p.Name AS ProductName,
sod.OrderQty,
sod.UnitPrice, sod.LineTotal
FROM Production.Product p INNER JOIN Sales.SalesOrderDetail sod
ON p.ProductID = sod.ProductID;
-- OUTER JOIN [database: AdventureWorks]

-- 1.  Show Name in Production.Product as “ProductName” and Name in
-- Production.ProductSubcategory as “Subcategory”. You need to use
-- ProductSubcategoryID as the matching ID and use LEFT outer join.

SELECT
p.Name AS ProductName,
ps.Name AS Subcategory
FROM Production.Product p
LEFT OUTER JOIN Production.ProductSubcategory ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID;

-- 2.  Please apply RIGHT outer join for the question 1. What is the
-- difference (If there is difference or no difference, explain the
-- reason)?

SELECT
p.Name AS ProductName,
ps.Name AS Subcategory
FROM Production.Product p
RIGHT OUTER JOIN Production.ProductSubcategory ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID;)
[RIGHT OUTER JOIN (BASE):
-   Retrieves all records from Production.ProductSubcategory, and if
there is no matching product, it returns NULL in the ProductName
column.
-   Ensures that all subcategories are listed, even if they don’t have
any products assigned to them.
LEFT OUTER JOIN (REFERENCESS):
-   Retrieves all records from Production.Product, and if there is no
matching subcategory, it returns NULL in the Subcategory column.
-   Ensures that all products are listed, even if they don't belong to a
subcategory]
Difference
Yes, there can be a difference if there are product subcategories that
do not contain any products.
-   If all subcategories contain at least one product, then both queries
will return the same result.
-   If there are subcategories without products, then the RIGHT OUTER
JOIN will include those subcategories with NULL in the ProductName
column, whereas the LEFT OUTER JOIN will not include them.
LEFT JOIN returns all rows from the left table and matching rows from
the right table.
RIGHT JOIN returns all rows from the right table and matching rows from
the left table.

-- 3.  From Sales.SalesPerson, display BusinessEntityID, TerritoryID, and
-- SalesLastYear, and CommissionPCT, and from
-- Sales.SalesPersonQuotaHistory, display QuotaDate and SalesQuota.
-- Please use BusinessEntityID as the matching ID and use RIGHT outer
-- join.

SELECT sp.BusinessEntityID,
sp.TerritoryID,
sp.SalesLastYear,
sp.CommissionPct,
sqh.QuotaDate,
sqh.SalesQuota
FROM Sales.SalesPersonQuotaHistory sqh
RIGHT OUTER JOIN Sales.SalesPerson sp
ON sp.BusinessEntityID = sqh.BusinessEntityID;

-- 4.  Please apply LEFT outer join for the question 3. What is the
-- difference (If there is difference or no difference, explain the
-- reason)?

SELECT
SP.BusinessEntityID,
SP.TerritoryID,
SP.SalesLastYear,
SP.CommissionPCT,
SQH.QuotaDate,
SQH.SalesQuota
FROM
Sales.SalesPerson SP
LEFT OUTER JOIN
Sales.SalesPersonQuotaHistory SQH
ON SP.BusinessEntityID = SQH.BusinessEntityID;
-- RIGHT OUTER JOIN :
-- -   This query prioritizes the Sales.SalesPersonQuotaHistory table. It
-- returns all quota history records, regardless of whether there's a
-- corresponding salesperson record. If a quota history record doesn't
-- have a matching salesperson record (based on BusinessEntityID), the
-- salesperson columns (TerritoryID, SalesLastYear, CommissionPCT) will
-- be NULL.
-- LEFT OUTER JOIN :
-- -   This query prioritizes the Sales.SalesPerson table. It returns all
-- salesperson records, regardless of whether there's a corresponding
-- quota history record. If a salesperson record doesn't have a
-- matching quota history record, the quota history columns (QuotaDate,
-- SalesQuota) will be NULL.
-- The key difference is which table that determines the base records that
-- will be returned.
-- -   LEFT JOIN returns all rows from the left table.
-- -   RIGHT JOIN returns all rows from the right table.
