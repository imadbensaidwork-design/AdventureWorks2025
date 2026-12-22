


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

  

  