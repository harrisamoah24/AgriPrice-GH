-- Identify duplicate market-date-commodity records

SELECT
    market_id,
    price_date,
    commodity,
    COUNT(*) AS DuplicateCount
FROM dbo.CommodityPrices
GROUP BY
    market_id,
    price_date,
    commodity
HAVING COUNT(*) > 1;