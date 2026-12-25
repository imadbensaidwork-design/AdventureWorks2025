-- Schema som innehåller metadata om databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'; -- filtrerar bort vyer och visar endast vanliga tabeller

-- Kontrollera det första och sista orderdatumet
-- Resultat: 2022-05-30 till 2025-06-29 (3 år och 1 månad)
SELECT
    MIN(OrderDate),
    MAX(OrderDate)
FROM Sales.SalesOrderHeader;

---------------------------

-- Försöker räkna ut hur valutaomvandling hanteras i databasen - kan ej verifiera något
SELECT
    COUNT(*) AS Antal_ordrar,
    cr.FromCurrencyCode,
    cr.ToCurrencyCode
FROM Sales.SalesOrderHeader AS soh
LEFT JOIN Sales.CurrencyRate AS cr
    ON soh.CurrencyRateID = cr.CurrencyRateID
GROUP BY
    cr.FromCurrencyCode,
    cr.ToCurrencyCode;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'SalesOrderDetail'
    AND COLUMN_NAME = 'LineTotal';

---------------------------

-- PERIOD A: 2022-05-29 - 2023-01-01
SELECT * FROM Sales.SalesOrderDetail

-- PERIOD A: 2022-05-29 till 2023-01-01
SELECT
    SUM(sod.LineTotal) AS control_PeriodA
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2022-05-29' AND soh.OrderDate < '2023-01-01';

-- PERIOD B: 2023-01-01 till 2025-07-01
SELECT
    SUM(sod.LineTotal) AS control_PeriodB
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2023-01-01' AND soh.OrderDate < '2025-07-01';


-- PERIOD C: 2026-01-01 till 2027-07-01
-- Förväntat resultat: 0, eftersom perioden saknar försäljning.
SELECT
    COALESCE(SUM(sod.LineTotal), 0) AS control_PeriodC
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2026-01-01' AND soh.OrderDate < '2027-07-01';





SELECT
    st.Name AS Region,
    COUNT(DISTINCT soh.CustomerID) AS Unique_customers,
    COUNT(*) AS Orderlines
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = 'Central'
GROUP BY st.Name;


-- Välj en region från regionanalysens resultat.
-- Gör ett separat SQL-uttag för denna region som visar antal orderrader och antal unika CustomerID.
-- Kontrollera att antalet unika CustomerID stämmer med kundantalet för samma region i regionanalysen.
-- Visa kontrollens kod och resultat och förklara varför antal orderrader inte är samma mått som antal kunder.


SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.SalesTerritory

Tabeller:
- Sales.SalesTerritory för region (SalesTerritory.Name)
- Sales.SalesOrderHeader för CustomerID, för att kunna räkna antalet unika kunder
- Sales.SalesOrderDetail för att kunna räkna och visa antalet orderrader för den utvalda regionen (Central)

Metod:
- Använda INNER JOIN med utgångspunkt i SalesOrderDetail (SalesOrderDetail -> SalesOrderHeader -> SalesTerritory)
- Använda COUNT(DISTINCT) för CustomerID för att kunna räkna antalet unika kunder
- Använda COUNT (*) för att räkna antalet orderrader (rader) i SalesOrderDetail
- 


