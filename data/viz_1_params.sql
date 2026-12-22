


-- PERIOD A: 2022-05-29 - 2023-01-01

SELECT * FROM Sales.SalesOrderDetail

-- PERIOD A: 2022-05-29 till 2023-01-01
SELECT
    SUM(sod.LineTotal) AS control_PeriodA
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2022-05-29' AND soh.OrderDate < '2023-01-01';

------------------------------------------

-- PERIOD B: 2023-01-01 till 2025-07-01
SELECT
    SUM(sod.LineTotal) AS control_PeriodB
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2023-01-01' AND soh.OrderDate < '2025-07-01';

------------------------------------------

-- PERIOD C: 2026-01-01 till 2027-07-01
-- Förväntat resultat: 0, eftersom perioden saknar försäljning.
SELECT
    COALESCE(SUM(sod.LineTotal), 0) AS control_PeriodC
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2026-01-01' AND soh.OrderDate < '2027-07-01';
  

  -- visa alla tabeller i databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES -- ett schema som innehåller metadata om databasen
WHERE TABLE_TYPE = 'BASE TABLE';        -- Filtrera bort vyer och visa endast vanliga tabeller

SELECT * FROM Sales.SalesTerritory är kopplad till Sales.SalesOrderHeader genom TerritoryID
SELECT * FROM Sales.SalesOrderHeader är kopplad till Sales.SalesOrderDetail genom SalesOrderID
SELECT * FROM Sales.SalesOrderDetail är kopplad till Production.Product genom ProductID
SELECT * FROM Production.Product är kopplad till Production.ProductSubcategory genom ProductSubcategoryID
SELECT * FROM Production.ProductSubcategory är kopplad till Production.ProductCategory genom ProductCategoryID


