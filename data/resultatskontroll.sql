
-- Resultatkontroll av analys 1-3
-- summering av SalesOrderDetail.LineTotal (används som referens i resultatkontroll)
SELECT
SUM(SalesOrderDetail.LineTotal) AS Total_reference
FROM Sales.SalesOrderDetail


-- kontroll av kundantal i en av regionerna: US, Central

-- Gör ett separat SQL-uttag för denna region som visar antal orderrader och antal unika CustomerID

SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader

SELECT
st.Name AS Region,


COUNT(DISTINCT soh.CustomerID) AS Unique_customers -- DISTINCT säkerställer att en kund endast räknas en gång, även om den har flera ordrar
FROM Sales.SalesOrderDetail sod
LEFT JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID  -- kopplar orderdetaljer till respektive order
LEFT JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID        -- kopplar respektive order till dess försäljningsterritorium
WHERE st.Name = 'Central';
