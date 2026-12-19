
-- Resultatkontroll totalsumma i analys 1-3
-- summering av SalesOrderDetail.LineTotal (används som referens i resultatkontroll)
SELECT
SUM(SalesOrderDetail.LineTotal) AS Total_reference
FROM Sales.SalesOrderDetail


-- kontroll av kundantal i en av regionerna: US Central
-- Gör ett separat SQL-uttag för US Central som visar antal orderrader och antal unika CustomerID
SELECT * FROM Sales.SalesOrderDetail -- ger oss orderrader
SELECT * FROM Sales.SalesOrderHeader -- ger oss huvudorder, CustomerID och TerritoryID(FK)
SELECT * FROM Sales.SalesTerritory   -- ger oss region och TerritoryID (PK)

SELECT
st.Name AS Region, -- visa name som region
COUNT(DISTINCT soh.CustomerID) AS Unique_customers, -- räkna unika CustomerID från SaleOrderHeader soh
COUNT(DISTINCT sod.SalesOrderID) AS Orderline
FROM Sales.SalesOrderDetail sod
LEFT JOIN Sales.SalesorderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
LEFT JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
GROUP BY st.Name
HAVING st.Name = 'Central';



SELECT * FROM Production.Product
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.ProductCategory

SELECT * FROM Sales.SalesOrderDetail -- ger oss orderrader
SELECT * FROM Sales.SalesOrderHeader -- ger oss huvudorder, CustomerID och TerritoryID(FK)
SELECT * FROM Sales.SalesTerritory   -- ger oss region och TerritoryID (PK)