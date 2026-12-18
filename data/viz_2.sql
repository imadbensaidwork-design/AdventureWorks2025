
-- Visa alla tabeller i databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES -- Ett schema som innehåller metadata om databasen
WHERE TABLE_TYPE = 'BASE TABLE';        -- Filtrera bort vyer och visa endast vanliga tabeller


-- Analys 2: Hur varierar försäljningsbeloppet över den tillgängliga perioden?


--# Analysera tabellerna
SELECT * FROM Sales.SalesOrderDetail;
SELECT * FROM Sales.SalesOrderHeader;

-- Kontrollera det första och sista orderdatumet
SELECT
    MIN(OrderDate),
    MAX(OrderDate)
FROM Sales.SalesOrderHeader;
-- Resultat: 2022-05-30 till 2025-06-29 (3 år och 1 månad)


-- Koppla ihop tabellerna och beräkna månadsförsäljningen
SELECT
    YEAR(soh.OrderDate) AS Year_n,
    DATENAME(MONTH, soh.OrderDate) AS Month_,
    MONTH(soh.OrderDate) AS Month_n,
    SUM(sod.LineTotal) AS Total_sales

FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
GROUP BY
    MONTH(soh.OrderDate),
    YEAR(soh.OrderDate),
    DATENAME(MONTH, soh.OrderDate)
ORDER BY
    Year_n,
    MONTH(soh.OrderDate) ASC;


--# Undersök skillnaden mellan maj 2022 och juni 2025
-- Maj 2022: försäljning på cirka 500 000
-- Juni 2025: försäljning på cirka 45 000, ungefär tio gånger mindre.


--# Kontrollera antalet ordrar under respektive månad för att undersöka skillnaden.

-- antalet ordrar i maj 2022 och juni 2025
SELECT
    COUNT(soh.SalesOrderID)
FROM Sales.SalesOrderHeader soh
WHERE OrderDate BETWEEN '2022-05-30' AND '2022-05-31';

SELECT
    COUNT(soh.SalesOrderID)
FROM Sales.SalesOrderHeader soh
WHERE OrderDate BETWEEN '2025-06-01' AND '2025-06-29';

-- 47 ordrar mellan 2022-05-30 och 2022-05-31
-- 905 ordrar mellan 2025-06-01 och 2025-06-29

--# Undersök om skillnaden kan förklaras av försäljningen per produktkategori

-- Försäljning per produktkategori i juni 2025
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
WHERE OrderDate >= '2025-06-01' AND OrderDate < '2025-07-01'
GROUP BY COALESCE(pc.Name, 'Saknar kategori');

-- Clothing: 15 900,23
-- Accessories: 31 591,32

-- Försäljning per produktkategori i maj 2022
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
WHERE OrderDate >= '2022-05-30' AND OrderDate < '2022-06-01'
GROUP BY COALESCE(pc.Name, 'Saknar kategori');

-- Accessories: 1 695,67
-- Bikes: 481 640,66
-- Clothing: 2 875,15
-- Components: 31 525,96

--# Kontrollera om det finns ordrar som saknar motsvarande orderrader i SalesOrderDetail
SELECT COUNT(*)
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE sod.SalesOrderID IS NULL;
-- Resultat: 0 ordrar saknar motsvarande orderrad i SalesOrderDetail


--# Sammanfatta den totala försäljningen under april 2025 (toppnotering)
SELECT
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-04-01'
  AND soh.OrderDate < '2025-05-01';
-- Resultat: 5222758.742338

--# Sammanfatta den totala försäljningen under juni 2025 (bottennotering)
SELECT
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-06-01'
  AND soh.OrderDate < '2025-07-01';
-- Resultat: 47491.550000


--# Räkna antalet ordrar under maj 2022
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2022-05-01'
  AND soh.OrderDate < '2022-06-01';
-- Resultat: 47


--# Räkna antalet ordrar under augusti 2022
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2022-08-01'
  AND soh.OrderDate < '2022-09-01';
-- Resultat: 189


--# Räkna antalet ordrar under juni 2025
SELECT
    COUNT(DISTINCT soh.SalesOrderID) AS Total_orders
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.OrderDate >= '2025-06-01'
  AND soh.OrderDate < '2025-07-01';
-- Resultat: 905