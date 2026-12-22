SELECT
    c.CountryName,
    COUNT(f.SalesKey) AS NumberOfSales,
    SUM(f.SalesAmount) AS TotalRevenue
FROM dw.Dim_Country c
LEFT JOIN dw.Fact_Sales f
    ON c.CountryKey = f.CountryKey
GROUP BY c.CountryName
ORDER BY TotalRevenue DESC;
 

 SELECT
    CountryName,
    TotalRevenue
FROM
(
    SELECT
        c.CountryName,
        SUM(f.SalesAmount) AS TotalRevenue
    FROM dw.Dim_Country c
    INNER JOIN dw.Fact_Sales f
        ON c.CountryKey = f.CountryKey
    GROUP BY c.CountryName
) AS CountrySales
WHERE TotalRevenue >
(
    SELECT AVG(TotalRevenue)
    FROM
    (
        SELECT
            SUM(SalesAmount) AS TotalRevenue
        FROM dw.Fact_Sales
        GROUP BY CountryKey
    ) AS AverageSales
)
ORDER BY TotalRevenue DESC;

SELECT
    c.CountryName,
    d.YearNumber,
    d.MonthName,
    SUM(f.SalesAmount) AS MonthlyRevenue
FROM dw.Fact_Sales f
INNER JOIN dw.Dim_Country c
    ON f.CountryKey = c.CountryKey
INNER JOIN dw.Dim_Date d
    ON f.DateKey = d.DateKey
GROUP BY
    f.CountryKey,
    c.CountryName,
    d.YearNumber,
    d.MonthNumber,
    d.MonthName
HAVING SUM(f.SalesAmount) >
(
    SELECT AVG(MonthlyRevenue)
    FROM
    (
        SELECT
            SUM(f2.SalesAmount) AS MonthlyRevenue
        FROM dw.Fact_Sales f2
        INNER JOIN dw.Dim_Date d2
            ON f2.DateKey = d2.DateKey
        WHERE f2.CountryKey = f.CountryKey
        GROUP BY
            d2.YearNumber,
            d2.MonthNumber
    ) AS CountryMonthlyAverage
)
ORDER BY
    c.CountryName,
    d.YearNumber,
    d.MonthNumber;




WITH ProductSales AS
(
    SELECT
        c.CountryName,
        p.StockCode,
        p.Description,
        SUM(f.SalesAmount) AS ProductRevenue
    FROM dw.Fact_Sales f
    INNER JOIN dw.Dim_Product p
        ON f.ProductKey = p.ProductKey
    INNER JOIN dw.Dim_Country c
        ON f.CountryKey = c.CountryKey
    GROUP BY
        c.CountryName,
        p.StockCode,
        p.Description
),
RankedProducts AS
(
    SELECT
        CountryName,
        StockCode,
        Description,
        ProductRevenue,
        DENSE_RANK() OVER
        (
            PARTITION BY CountryName
            ORDER BY ProductRevenue DESC
        ) AS RevenueRank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE RevenueRank <= 3
ORDER BY CountryName, RevenueRank