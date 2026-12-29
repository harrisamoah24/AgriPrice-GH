USE AgriPrice_GH;
GO

-- Business Question 1:
-- Identify the 10 lowest-priced maize markets

SELECT TOP 10
    market,
    region,
    price_date,
    ROUND(estimated_unit_price, 2) AS Price_Per_Kg,
    has_original_price

FROM dbo.CommodityPrices

WHERE commodity = 'maize'

AND price_date = (
    SELECT MAX(price_date)
    FROM dbo.CommodityPrices
    WHERE commodity = 'maize'
)

ORDER BY estimated_unit_price ASC, market ASC;

-- Business Question 2:
-- Identify the three lowest-priced markets
-- for each commodity

WITH MarketRanking AS (
    SELECT
        commodity,
        market,
        region,
        standard_unit,
        estimated_unit_price,
        has_original_price,

        ROW_NUMBER() OVER (
            PARTITION BY commodity
            ORDER BY estimated_unit_price ASC,
                     market_id ASC
        ) AS MarketRank

    FROM dbo.CommodityPrices

    WHERE price_date = (
        SELECT MAX(price_date)
        FROM dbo.CommodityPrices
    )
)

SELECT
    commodity,
    market,
    region,
    standard_unit,
    CAST(estimated_unit_price AS DECIMAL(12,4))
        AS EstimatedPrice,
    has_original_price,
    MarketRank

FROM MarketRanking

WHERE MarketRank <= 3

ORDER BY commodity, MarketRank;

-- Business Question 3:
-- Calculate year-over-year maize price changes

WITH MonthlyPrices AS (
    SELECT
        price_date,
        AVG(estimated_unit_price) AS AveragePrice

    FROM dbo.CommodityPrices

    WHERE commodity = 'maize'

    GROUP BY price_date
),

PreviousYearPrices AS (
    SELECT
        price_date,
        AveragePrice,

        LAG(AveragePrice, 12) OVER (
            ORDER BY price_date
        ) AS PreviousYearPrice

    FROM MonthlyPrices
)

SELECT
    price_date,

    CAST(AveragePrice AS DECIMAL(12,4))
        AS AveragePrice,

    CAST(PreviousYearPrice AS DECIMAL(12,4))
        AS PreviousYearPrice,

    CAST(
        (AveragePrice - PreviousYearPrice)
        / NULLIF(PreviousYearPrice, 0) * 100
        AS DECIMAL(10,2)
    ) AS YoY_Change_Pct

FROM PreviousYearPrices

ORDER BY price_date DESC;


-- Business Question 4:
-- Assess original price availability

SELECT
    commodity,

    COUNT(*) AS TotalRecords,

    COUNT(original_price) AS OriginalRecords,

    COUNT(*) - COUNT(original_price)
        AS MissingOriginalRecords,

    CAST(
        COUNT(original_price) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Coverage_Pct

FROM dbo.CommodityPrices

GROUP BY commodity

ORDER BY Coverage_Pct DESC;