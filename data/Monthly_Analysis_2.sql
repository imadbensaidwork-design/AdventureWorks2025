
-- analys 2: hur varierar försäljningsbeloppet över den tillgängliga perioden?

-- 1. undersök tabellerna
SELECT * FROM Sales.SalesOrderDetail;
SELECT * FROM Sales.SalesOrderHeader;

-- 2. kontrollera tillgänglig försäljningsperiod
-- resultat: 2022-05-30 till 2025-06-29 (3 år och 1 månad)
SELECT
    MIN(OrderDate),
    MAX(OrderDate)
FROM Sales.SalesOrderHeader;

-- 3. beräkna försäljningen per månad
SELECT
    YEAR(soh.OrderDate) AS Year_n,           
    DATENAME(MONTH, soh.OrderDate) AS Month_,
    MONTH(soh.OrderDate) AS Month_n,        
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
GROUP BY
    YEAR(soh.OrderDate),
    MONTH(soh.OrderDate),
    DATENAME(MONTH, soh.OrderDate)
ORDER BY
    Year_n,
    Month_n;

-- 4. undersök den stora skillnaden mellan maj 2022 och juni 2025
-- antal ordrar i maj 2022
-- resultat: 47 ordrar
SELECT
    COUNT(soh.SalesOrderID)
FROM Sales.SalesOrderHeader soh
WHERE OrderDate >= '2022-05-30'
  AND OrderDate < '2022-06-01';

-- antal ordrar i juni 2025
-- resultat: 905 ordrar
SELECT
    COUNT(soh.SalesOrderID)
FROM Sales.SalesOrderHeader soh
WHERE OrderDate >= '2025-06-01'
  AND OrderDate < '2025-06-30';

-- 5. jämför försäljningen per produktkategori i de två månaderna
-- maj 2022
-- Accessories: 1 695,67
-- Bikes: 481 640,66
-- Clothing: 2 875,15
-- Components: 31 525,96
SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory,
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Production.Product p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE soh.OrderDate >= '2022-05-30'
  AND soh.OrderDate < '2022-06-01'
GROUP BY COALESCE(pc.Name, 'Saknar kategori');

-- juni 2025
-- Clothing: 15 900,23
-- Accessories: 31 591,32
SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory,
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Production.Product p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE soh.OrderDate >= '2025-06-01'
  AND soh.OrderDate < '2025-07-01'
GROUP BY COALESCE(pc.Name, 'Saknar kategori');

-- 6. kontrollera att samtliga ordrar har motsvarande orderrader
-- resultat: 0 ordrar saknar motsvarande orderrad i SalesOrderDetail
SELECT COUNT(*)
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE sod.SalesOrderID IS NULL;

-- 7. undersök månadens högsta och lägsta försäljningsbelopp
-- april 2025 (toppnotering)
-- resultat: 5 222 758,742338
SELECT
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-04-01'
  AND soh.OrderDate < '2025-05-01';

-- juni 2025 (bottennotering)
-- resultat: 47 491,550000
SELECT
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-06-01'
  AND soh.OrderDate < '2025-07-01';

-- 8. jämför antalet ordrar under utvalda månader
-- juni 2022
-- resultat: 217
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2022-06-01'
  AND soh.OrderDate < '2022-07-01';

-- juni 2023
-- resultat: 390
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2023-06-01'
  AND soh.OrderDate < '2023-07-01';

-- juni 2024
-- resultat: 741
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2024-06-01'
  AND soh.OrderDate < '2024-07-01';

  -- juni 2025
-- resultat: 905
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-06-01'
  AND soh.OrderDate < '2025-07-01';



