

USE `conversioniq_db`;

-- 1. Overall Business Performance
SELECT
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    COUNT(*) - SUM(Revenue) AS Non_Purchase_Sessions,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate_Percentage
FROM trusted_shoppers;

-- 2. Store-Level Performance
SELECT
    store_code,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY store_code
ORDER BY Purchase_Rate DESC;

-- 3. Visitor-Type Performance
SELECT
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY VisitorType
ORDER BY Purchase_Rate DESC;

-- 4. Traffic-Type Performance
SELECT
    TrafficType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY TrafficType
ORDER BY Purchase_Rate DESC;

-- 5. Monthly Performance
SELECT
    `Month`,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY `Month`
ORDER BY Total_Sessions DESC;

-- 6. Weekend vs Weekday Performance
SELECT
    CASE
        WHEN Weekend = 1 THEN 'Weekend'
        WHEN Weekend = 0 THEN 'Weekday'
        ELSE 'Unknown'
    END AS Session_Type,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY Weekend
ORDER BY Purchase_Rate DESC;

-- 7. Average Browsing Activity by Purchase Outcome
SELECT
    Revenue,
    COUNT(*) AS Total_Sessions,
    ROUND(AVG(ProductRelated), 2) AS Avg_Product_Pages,
    ROUND(AVG(ProductRelated_Duration), 2) AS Avg_Product_Duration,
    ROUND(AVG(BounceRates), 4) AS Avg_Bounce_Rate,
    ROUND(AVG(ExitRates), 4) AS Avg_Exit_Rate,
    ROUND(AVG(PageValues), 2) AS Avg_Page_Value
FROM trusted_shoppers
GROUP BY Revenue;

-- 8. Store Performance with Minimum Sample Size
SELECT
    store_code,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY store_code
HAVING COUNT(*) >= 100
ORDER BY Purchase_Rate ASC;

-- 9. Visitor-Type Session Distribution
SELECT
    VisitorType,
    COUNT(*) AS Total_Sessions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM trusted_shoppers),
        2
    ) AS Session_Percentage
FROM trusted_shoppers
GROUP BY VisitorType
ORDER BY Total_Sessions DESC;

-- 10. Traffic-Type Session Distribution
SELECT
    TrafficType,
    COUNT(*) AS Total_Sessions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM trusted_shoppers),
        2
    ) AS Session_Percentage
FROM trusted_shoppers
GROUP BY TrafficType
ORDER BY Total_Sessions DESC;

-- End of Business_Queries.sql
