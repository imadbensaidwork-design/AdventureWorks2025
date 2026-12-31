
-- visa alla tabeller i databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES -- ett schema som innehåller metadata om databasen
WHERE TABLE_TYPE = 'BASE TABLE';        -- Filtrera bort vyer och visa endast vanliga tabeller

-- Analys 3: Hur fördelas försäljningsbeloppet mellan orderregionerna, och har regionen med högst försäljning också flest kunder?
--# analysera tabellerna
SELECT * FROM Sales.SalesOrderDetail -- (Orderdetaljer = vad som ingår, t.ex. antal produkter, pris, etc) SalesOrderID / LineTotal
SELECT * FROM Sales.SalesOrderHeader -- (Orderhuvud = själva beställningen) TerritoryID / SalesOrderID / CustomerID
SELECT * FROM Sales.SalesTerritory   -- TerritoryID / ContrysRegionCode / Name

--# koppla ihop tabellerna 
--# beräkna försäljningsbeloppet och unika kunder per region 
SELECT
st.CountryRegionCode,
st.Name AS Region,
SUM(sod.LineTotal) AS Total_sales,
COUNT(DISTINCT soh.CustomerID) AS Unique_customers -- DISTINCT säkerställer att en kund endast räknas en gång, även om den har flera ordrar
FROM Sales.SalesOrderDetail sod
LEFT JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID  -- kopplar orderdetaljer till respektive order
LEFT JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID        -- kopplar respektive order till dess försäljningsterritorium
GROUP BY st.CountryRegionCode, st.Name
ORDER BY Total_sales DESC;
