USE AdventureWorks2025 -- byt från Master till AdventureWorks2025

-- UPPGIFT: ta fram antal produkter per kategori

-- visa alla tabeller i databasen
SELECT * FROM INFORMATION_SCHEMA.TABLES -- ett schema som innehåller metadata om databasen
WHERE TABLE_TYPE = 'BASE TABLE';        -- Filtrera bort vyer och visa endast vanliga tabeller

-- TABLE_SCHEMA: vilket schema tabellen tillhör, exempelvis Production (en logisk gruppering av tabeller)
-- TABLE_NAME: namnet på själva tabellen, exempelvis Product


SELECT * FROM Production.ProductCategory; -- hämta huvudkategorier
SELECT * FROM Production.ProductSubcategory; -- hämta subkategorier (kopplade till huvudkategorier)
-- varje Subcategory har en koppling till Productcategory
-- ID 1 = Bikes
-- ID 2 = Components
-- ID 3 = Clothing
-- ID 4 = Accessories
SELECT * FROM Production.Product -- hämta produkter (kopplade till subkategorier)


-- slå ihop tabeller: ProductCategory + ProductSubcategory + Product
-- för att 1. kunna visa antalet produkter per huvudkategori
SELECT
    pc.Name AS CategoryName, -- ProductCategory
    COUNT(DISTINCT p.ProductID) AS ProductCount -- DISTINCT: räkna bara unika rader

FROM Production.ProductCategory pc 
INNER JOIN Production.ProductSubcategory psc ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY pc.Name
ORDER BY ProductCount DESC;
-- Components	134
-- Bikes	    97
-- Clothing	    35
-- Accessories	29


-- 2. visa antalet produkter per subkategori
SELECT
    pc.Name AS CategoryName, -- ProductCategory
    psc.Name AS SubcategoryName,
    COUNT(DISTINCT p.ProductID) AS Product_count -- DISTINCT: räkna bara unika rader

FROM Production.ProductCategory pc 
INNER JOIN Production.ProductSubcategory psc ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
WHERE pc.Name = 'Bikes'
GROUP BY pc.Name, psc.Name;
-- Bikes	Mountain Bikes	32
-- Bikes	Road Bikes	    43
-- Bikes	Touring Bikes	22


