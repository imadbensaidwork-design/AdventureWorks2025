# OBS! lägg ev. in kontroller för att startdatum ligger före slutddatum

from datetime import datetime

def sales_category_date(start_date, end_date):  # funktion som tar emot två datum som argument.

    # SQL-frågan som hämtar total försäljning per produktkategori under den angivna perioden.
    sql = """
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
    WHERE soh.OrderDate >= :start_date  -- Inkluderar rader från och med startdatumet.
      AND soh.OrderDate < :end_date     -- Exkluderar slutdatumet.
    GROUP BY COALESCE(pc.Name, 'Saknar kategori')  -- Grupperar försäljningen per produktkategori.
    ORDER BY Total_sales DESC;  -- Sorterar kategorierna från högst till lägst försäljning.
    """

    # Anropar query_df() för att köra SQL-frågan och omvandla resultatet till en DataFrame.
    return query_df(
        sql,
        params={
            # Kopplar funktionens datumargument till parametrarna i SQL-frågan.
            "start_date": start_date,
            "end_date": end_date
        }
    )

# genom input-variabler kallar jag på funktionen sales_category_date
while True:
    start_date = str(input("Enter start date (YYYY-MM-DD):" ))
    try:
        datetime.strptime(start_date, "%Y-%m-%d")
    except ValueError:
            print("Invalid input! Enter your start date in the format YYYY-MM-DD")
            continue
    print("Valid input!")
    end_date = str(input("Enter end date (xxxx-xx-xx):" ))
    try:
            datetime.strptime(end_date, "%Y-%m-%d")
    except ValueError:
            print("Invalid input! Enter your end date in the format YYYY-MM-DD")
            continue
    print("Valid input!")
    break

sales_category_date(start_date, end_date)
