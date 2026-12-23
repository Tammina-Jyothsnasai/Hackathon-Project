USE `conversioniq_db`;

CREATE OR REPLACE VIEW vw_overall_performance AS
SELECT
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    COUNT(*) - SUM(Revenue) AS Non_Purchase_Sessions,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers;

CREATE OR REPLACE VIEW vw_store_performance AS
SELECT
    store_code,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY store_code;

CREATE OR REPLACE VIEW vw_visitor_performance AS
SELECT
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY VisitorType;

CREATE OR REPLACE VIEW vw_traffic_performance AS
SELECT
    TrafficType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY TrafficType;

CREATE OR REPLACE VIEW vw_monthly_performance AS
SELECT
    `Month`,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY `Month`;

CREATE OR REPLACE VIEW vw_browsing_behavior AS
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

CREATE OR REPLACE VIEW vw_weekend_performance AS
SELECT
    Weekend,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases,
    ROUND(AVG(Revenue) * 100, 2) AS Purchase_Rate
FROM trusted_shoppers
GROUP BY Weekend;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';
