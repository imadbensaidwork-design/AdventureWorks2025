
-- Analys 2: Hur varierar försäljningsbeloppet över den tillgängliga perioden?

-- Använd dessa tabeller
-- Sales.SalesOrderDetail för försäljningsbelopp
-- Sales.SalesOrderHeader för orderdatum

-- Gör följande
-- 1. Koppla ihop orderraderna med uppgifterna om deras order.

-- 2. Beräkna det totala försäljningsbeloppet för varje kalendermånad i SQL. Januari under ett år 
-- och januari under ett annat år ska vara två separata månadsresultat. Du ska inte beräkna separata årssummor.

-- 3.Visa en resultattabell med en rad för varje kalendermånad som har försäljning. Tabellen 
-- ska innehålla år, månad och månadens försäljningsbelopp. Sortera kronologiskt från äldst till nyast.

-- 4.Skapa ett linjediagram med en punkt per rad i resultattabellen. X-axeln ska visa månaderna i tidsordning med 
-- både år och månad, exempelvis i formatet ÅÅÅÅ-MM. Y-axeln ska visa respektive månads totala försäljningsbelopp. 
-- Diagrammet ska visa månadsutvecklingen över hela datumperioden.

-- 5.Beskriv hur månadsförsäljningen förändras över tid. Ange månaden med högst och månaden med lägst försäljningsbelopp 
-- med både år och månad. Ta hänsyn till om den tillgängliga perioden börjar eller slutar mitt i en månad. 
-- En enskild topp räcker inte för att fastställa ett återkommande säsongsmönster.

-- analysera tabeller
SELECT * FROM Sales.SalesOrderDetail;
-- key: SalesOrderID
-- key: SalesOrderDetailID
-- pris (styckvis och totalt), kvantitet, ProduktID, kampanj, rowguid(unik identifierare för enskild rad i databas)

SELECT * FROM Sales.SalesOrderHeader;
-- key: SalesOrderID
-- orderdatum, DueDate (då ordern förväntas vara klar eller levererad)
-- TerritoryID 
-- TotalDue(produktkostnad + skatt, frakt, etc.)


-- kontrollera tidigaste och senare orderdatumet
SELECT
MIN(OrderDate),
MAX(OrderDate)
FROM Sales.SalesOrderHeader;
-- 2022-05-30 --> 2025-06-29 (3 år och 1 månad)

-----

-- 2. Beräkna det totala försäljningsbeloppet för varje kalendermånad i SQL. Januari under ett år 
-- och januari under ett annat år ska vara två separata månadsresultat. Du ska inte beräkna separata årssummor.

-- 3.Visa en resultattabell med en rad för varje kalendermånad som har försäljning. Tabellen 
-- ska innehålla år, månad och månadens försäljningsbelopp. Sortera kronologiskt från äldst till nyast.

-----

-- koppla ihop tabeller
SELECT
SUM(sod.LineTotal) AS Total_sales, -- summera försäljningsbeloppet (LineTotal)
YEAR(soh.OrderDate) AS Year_n,     -- hämta år för OrderDate
DATENAME(MONTH, soh.OrderDate) AS Month_ -- hämta månadsnamnet för OrderDate

FROM Sales.SalesOrderDetail sod    -- koppla ihop tabeller 
LEFT JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID -- LEFT JOIN gör att vi får med alla Ordrar till SalesOrderHeader
GROUP BY MONTH(soh.OrderDate), YEAR(soh.OrderDate), DATENAME(MONTH, soh.OrderDate) -- gruppera försäljning per år och månad
ORDER BY Year_n, MONTH(soh.OrderDate) ASC; -- sortera kronologiskt efter år och månad








