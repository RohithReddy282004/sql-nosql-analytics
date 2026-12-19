-- AdventureWorks: subqueries with IN
-- bcis5420_ice_ch3_part_1
-- Using "IN"

-- 1.  In the table, AdventureWorks.Person.Person, display LastName and
-- FirstName of the employees that are sales people who are found in
-- AdventureWorks.Sales.SalesPerson. Please use BusinessEntityID to
-- find matching people [Tables: AdventureWorks.Person.Person and
-- AdventureWorks.Sales.SalesPerson]

SELECT LastName, FirstName
FROM AdventureWorks.Person.Person
WHERE BusinessEntityID IN
(SELECT BusinessEntityID FROM AdventureWorks.Sales.SalesPerson);

-- 2.  In the table, AdventureWorks.Sales.Customer, display CustomerID and
-- TerritoryID of the customers located in a territory covered by the
-- sales persons who have TerritoryID in
-- AdventureWorks.Sales.SalesPerson (i.e., their TerritoryID is not
-- null) [Table: AdventureWorks.Sales.Customer and
-- AdventureWorks.Sales.SalesPerson]

SELECT CustomerID, TerritoryID
FROM AdventureWorks.Sales.Customer
WHERE TerritoryID IN
(SELECT TerritoryID
FROM AdventureWorks.Sales.SalesPerson
WHERE TerritoryID IS NOT NULL);

-- 3.   Display CustomerID, StoreID, AccountNumber, TerritoryID of the
-- customers who have TerritoryID is equal to 1, 2, or 3. You MUST use
-- IN in the query [Table: AdventureWorks.Sales.Customer]

SELECT CustomerID, StoreID, AccountNumber, TerritoryID
FROM AdventureWorks.Sales.Customer
WHERE TerritoryID IN (1, 2, 3);
-- Using "EXISTS"

-- 1.  In the table, AdventureWorks.Sales.Customer, display CustomerID ,
-- PersonID, StoreID, and TerritoryID of the customers who have made at
-- least one order (i.e., existing in the table,
-- AdventureWorks.Sales.SalesOrderHeader)
-- [Table:AdventureWorks.Sales.Customer and
-- AdventureWorks.Sales.SalesOrderHeader]

SELECT CustomerID, PersonID, StoreID, TerritoryID
FROM AdventureWorks.Sales.Customer c
WHERE EXISTS
(SELECT 1
FROM AdventureWorks.Sales.SalesOrderHeader soh
WHERE soh.CustomerID = c.CustomerID);

-- 2.  In the table, AdventureWorks.Sales.Customer, display CustomerID ,
-- PersonID, StoreID, and TerritoryID of the customers who do not have
-- null in storeID and who have made at least one order (i.e., existing
-- in the table, AdventureWorks.Sales.SalesOrderHeader)
-- [Table:AdventureWorks.Sales.Customer and
-- AdventureWorks.Sales.SalesOrderHeader]

SELECT CustomerID, PersonID, StoreID, TerritoryID
FROM AdventureWorks.Sales.Customer c
WHERE StoreID IS NOT NULL AND EXISTS
( SELECT 1 FROM AdventureWorks.Sales.SalesOrderHeader soh
WHERE soh.CustomerID = c.CustomerID );
-- Using "ANY"

-- 1.  In the table, AdventureWorks.HumanResources.Employee, display
-- BusinessEntityID, LoginID, and JobTitle of the employees who have
-- SickLeaveHours greater than average of SickLeaveHours [Table:
-- AdventureWorks.HumanResources.Employee]

SELECT BusinessEntityID, LoginID, JobTitle FROM
AdventureWorks.HumanResources.Employee e
WHERE SickLeaveHours > ANY ( SELECT AVG(SickLeaveHours)
FROM AdventureWorks.HumanResources.Employee );

-- 2.   In the table, Adventureworks.Sales.SalesPerson, display
-- BusinessEntityID, TerritoryID, and SalesYTD of salespersons who have
-- TerritoryID (i.e., TerritoryID IS NOT NULL) and have SalesYTD larger
-- than average of SubTotal in the table,
-- Adventureworks.Sales.SalesOrderHeader [Tables:
-- Adventureworks.Sales.SalesPerson and
-- Adventureworks.Sales.SalesOrderHeader]

SELECT BusinessEntityID, TerritoryID, SalesYTD
FROM AdventureWorks.Sales.SalesPerson sp
WHERE TerritoryID IS NOT NULL
AND SalesYTD > ANY ( SELECT AVG(SubTotal)
FROM AdventureWorks.Sales.SalesOrderHeader );
