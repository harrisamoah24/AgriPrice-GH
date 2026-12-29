USE AgriPrice_GH;
GO

CREATE OR ALTER VIEW dbo.vw_MonthlyCommodityKPIs
AS

SELECT
    price_date,
    commodity,
    standard_unit,

    COUNT(DISTINCT market_id) AS market_count,

    AVG(estimated_unit_price) AS average_price,

    MIN(estimated_unit_price) AS lowest_price,

    MAX(estimated_unit_price) AS highest_price,

    COUNT(original_price) AS original_price_records,

    CAST(
        COUNT(original_price) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS original_price_coverage_pct

FROM dbo.CommodityPrices

GROUP BY
    price_date,
    commodity,
    standard_unit;
GO

CREATE OR ALTER VIEW dbo.vw_LatestMarketPrices
AS

SELECT
    market_id,
    market,
    region,
    latitude,
    longitude,
    price_date,
    commodity,
    standard_unit,
    estimated_unit_price,
    original_unit_price,
    has_original_price,

    ROW_NUMBER() OVER (
        PARTITION BY commodity
        ORDER BY estimated_unit_price ASC,
                 market_id ASC
    ) AS market_rank

FROM dbo.CommodityPrices

WHERE price_date = (
    SELECT MAX(price_date)
    FROM dbo.CommodityPrices
);
GO

-- Validate monthly KPI view

SELECT COUNT(*) AS MonthlyKPIRecords
FROM dbo.vw_MonthlyCommodityKPIs;

-- Validate latest market prices view

SELECT COUNT(*) AS LatestMarketRecords
FROM dbo.vw_LatestMarketPrices;

-- Preview the five cheapest maize markets

SELECT *
FROM dbo.vw_LatestMarketPrices
WHERE commodity = 'maize'
AND market_rank <= 5
ORDER BY market_rank;