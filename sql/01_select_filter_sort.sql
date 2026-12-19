-- AdventureWorks: SELECT, filtering and sorting (Person.StateProvince)
-- Using AdventureWorks database and use table Person.StateProvince, write
-- SQL queries to answer following questions.

-- A. SELECT

-- 1.  Show all rows and columns of the table.

select * from
Adventureworks.Person.StateProvince

-- 2.  Show top 10 rows of the table.

Select top 10 *from
Adventureworks.Person.StateProvince

-- 3.  Show top 22 percent of the table.

select top 22 percent * from
Adventureworks.person.StateProvince

-- 4.  Show StateProvinceID, StateProvinceCode, and CountryRegionCode of
-- the table.

select StateProvinceID, StateProvinceCode, CountryRegionCode from
Adventureworks.person.StateProvince

-- B. DISTINCT, ORDER BY, and WHERE

-- 1.  Show unique values in CountryRegionCode without duplications.

select distinct CountryRegionCode from
Adventureworks.person.StateProvince

-- 2.  Show all data of the table. Sort by StateProvinceCode.

select * from
Adventureworks.person.StateProvince order by
StateProvinceCode

-- 3.  Show all data of the table. Sort by StateProvinceCode in descending
-- order.

select * from
Adventureworksperson.StateProvince order by
StateProvinceCode desc

-- 4.  Show all data of the table. Sort by StateProvinceCode and
-- ModifiedDate.

select * from
Adventureworksperson.StateProvince order by
StateProvinceCode, ModifiedDate

-- 5.  Show all data of the table. Sort by StateProvinceID in descending
-- order.

select * from
Adventureworks.person.StateProvince order by
StateProvinceID desc

-- 6.  Show all data that IsOnlyStateProvinceFlag is equal to 1.

select * from
Adventureworks.person.StateProvince where
IsOnlyStateProvinceFlag = 1

-- 7.  Show all data that Name starts with “South”

select * from
Adventureworks.person.StateProvince where
name like 'south%'

-- 8.  Show all data that Name consists of “South”

select * from
Adventureworks.person.StateProvince where
name like '%south%'

-- 9.  Show all data that Record is modified before “2010-01-01”

select * from
Adventureworks.person.StateProvince where
ModifiedDate < ‘2010-01-01’

-- 10. Show StateProvinceID, StateProvinceCode, and CountryRegionCode that
-- are with CountryRegionCode, FR.

SELECT StateProvinceID, StateProvinceCode, CountryRegionCode From
Adventureworks.person.StateProvince where
CountryRegionCode ='FR'
Previous
