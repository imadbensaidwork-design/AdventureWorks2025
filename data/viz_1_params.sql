
SELECT
    COALESCE(pc.Name, 'Saknar kategori') AS ProductCategory, 
    -- 1. SQL kontrollerar pc.Name.
    -- 2. Om pc.Name innehåller ett kategorinamn → visa det.
    -- 3. Om pc.Name är NULL → visa 'Saknar kategori' istället.
    SUM(sod.LineTotal) AS Total_sales
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesOrderDetail sod on soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID 
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE soh.OrderDate >= :start_date AND soh.OrderDate < :end_date
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Total_sales DESC;
