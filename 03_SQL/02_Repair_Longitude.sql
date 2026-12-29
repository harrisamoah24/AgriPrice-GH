USE AgriPrice_GH;
GO

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(*) - COUNT(latitude) AS MissingLatitude,
    COUNT(*) - COUNT(longitude) AS MissingLongitude,
    COUNT(*) - COUNT(estimated_unit_price) AS MissingPrices
FROM dbo.CommodityPrices;