
-- visa alla tabeller i databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES -- ett schema som innehåller metadata om databasen
WHERE TABLE_TYPE = 'BASE TABLE';        -- Filtrera bort vyer och visa endast vanliga tabeller

-- Analys 1: Vilka produkt(huvud)kategorier står för störst respektive minst försäljningsbelopp?

-- Använd dessa tabeller
-- Sales.SalesOrderDetail för försäljningsbelopp och produktens ID.
-- Production.Product för produktuppgifter och kopplingen till underkategori.
-- Production.ProductSubcategory för kopplingen mellan underkategori och huvudkategori.
-- Production.ProductCategory för huvudkategorins namn.

-- Gör följande
-- Koppla ihop tabellerna så att varje orderrads belopp kan hänföras till rätt huvudkategori.
-- Beräkna det totala försäljningsbeloppet per huvudkategori i SQL. Behåll belopp utan kategorimatchning enligt de gemensamma reglerna ovan.
-- *Summera LineTotal för alla orderrader som tillhör respektive huvudkategori.
-- Visa en resultattabell med huvudkategori och försäljningsbelopp. Sortera från högst till lägst belopp.
-- Skapa ett stapeldiagram över resultatet.
-- Beskriv vilken huvudkategori som har störst respektive minst försäljningsbelopp och ange beloppen. Försäljningsbelopp visar inte i sig vilken kategori som är mest lönsam.

-- visa aktuella tabeller
SELECT * FROM Sales.SalesOrderDetail     -- ProductID och LineTotal (slutpris produkt)
SELECT * FROM Production.Product         -- ProductID och ProductSubcategoryID
SELECT * FROM Production.ProductSubcategory -- ProductSubcategoryID oc ProductCategoryId
SELECT * FROM Production.ProductCategory -- ProductCategoryID


-- kontroller antalet Products som saknar ProductSubcategoryID
-- 209 saknar ProductSubcategoryID och kan därmed inte knytas till någon ProductCategory
SELECT
    COUNT(*) AS Antal_null 
    -- COUNT(*) räknar alla rader som matchar villkoret
    -- COUNT(p.ProductSubcategoryID) räknar bara rader där kolumnen inte är NULL
FROM Production.Product p
WHERE p.ProductSubcategoryID IS NULL;


-- Kontrollerar om Products som saknar ProductSubcategory förekommer i försäljningen
SELECT
    COUNT(*) AS Antal_order_rader -- 3. Räknar antalet orderrader (försäljningsrader)
FROM Sales.SalesOrderDetail sod -- 1. Utgår från försäljningsraderna
INNER JOIN Production.Product p -- 2. Kopplar försäljningsraderna till produkterna
    ON sod.ProductID = p.ProductID
WHERE p.ProductSubcategoryID IS NULL; -- 4. Filtrerar fram produkter som saknar underkategori


-- koppla ihop tabellerna: SalesOrderDetal -> ProductCategory
SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory, 
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID -- LEFT join för att få med Products som ev saknar ProductSubcateogoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID          -- LEFT join för att få med ev. ProductSubcateogryID som ev saknar ProductCategoryID
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Total_sales DESC;

-- KOMMENTAR
-- Det finns 209 produkter utan underkategori i produktregistret.
-- Ingen av dessa produkter förekommer på någon försäljningsrad i SalesOrderDetail.
-- Därför finns det ingen försäljning att redovisa under Saknar_kategori.

SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory, 
    ROUND(SUM(sod.LineTotal), 2) AS Total_sales
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID          
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Total_sales DESC;