
-- Kontrollera att samma försäljningsbelopp finns med i alla tre analyserna. Gör följande i notebooken:

-- 1. Skriv en separat SQL-fråga som summerar LineTotal från alla rader i Sales.SalesOrderDetail. 
-- Använd inga JOIN i denna fråga. Visa frågan och totalsumman. Detta är beloppet du ska jämföra analyserna med.

-- 2. Summera försäljningsbeloppen i kategorianalysens färdiga resultattabell och jämför med beloppet från steg 1.

-- 3. Gör samma jämförelse för månadsanalysen och regionanalysen.

-- 4. Visa de fyra totalsummorna och skriv om de stämmer överens. Om de skiljer sig behöver du undersöka vilka rader 
-- som har tappats bort eller räknats flera gånger och rätta frågorna.


-- 1
SELECT
SUM(SalesOrderDetail.LineTotal) AS Total_reference
FROM Sales.SalesOrderDetail

-- 2
SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory, 
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID -- LEFT join för att få med Products som ev saknar ProductSubcateogoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID          -- LEFT join för att få med ev. ProductSubcateogryID som ev saknar ProductCategoryID
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Total_sales DESC;

-- 3