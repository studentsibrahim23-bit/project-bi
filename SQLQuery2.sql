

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
ORDER BY CountryName, RevenueRank;
