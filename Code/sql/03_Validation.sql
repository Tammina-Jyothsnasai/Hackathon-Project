USE `conversioniq_db`;

-- 1. Check Total Records
SELECT COUNT(*) AS Total_Trusted_Records
FROM trusted_shoppers;

-- 2. Check Missing Important Values
SELECT
    SUM(record_id IS NULL OR record_id = '') AS Missing_Record_ID,
    SUM(source_record_id IS NULL OR source_record_id = '') AS Missing_Source_ID,
    SUM(store_code IS NULL OR store_code = '') AS Missing_Store,
    SUM(Revenue IS NULL) AS Missing_Revenue
FROM trusted_shoppers;

-- 3. Check Duplicate Record IDs
SELECT
    record_id,
    COUNT(*) AS Duplicate_Count
FROM trusted_shoppers
GROUP BY record_id
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

-- 4. Check Duplicate Source Record IDs
SELECT
    source_record_id,
    COUNT(*) AS Duplicate_Count
FROM trusted_shoppers
GROUP BY source_record_id
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

-- 5. Check Invalid Revenue Values
SELECT
    Revenue,
    COUNT(*) AS Total_Records
FROM trusted_shoppers
GROUP BY Revenue
ORDER BY Revenue;

-- 6. Check Invalid Weekend Values
SELECT
    Weekend,
    COUNT(*) AS Total_Records
FROM trusted_shoppers
GROUP BY Weekend
ORDER BY Weekend;

-- 7. Check Negative Numeric Values
SELECT
    SUM(Administrative < 0) AS Negative_Administrative,
    SUM(Informational < 0) AS Negative_Informational,
    SUM(ProductRelated < 0) AS Negative_ProductRelated,
    SUM(Administrative_Duration < 0) AS Negative_Admin_Duration,
    SUM(Informational_Duration < 0) AS Negative_Info_Duration,
    SUM(ProductRelated_Duration < 0) AS Negative_Product_Duration,
    SUM(PageValues < 0) AS Negative_PageValues
FROM trusted_shoppers;

-- 8. Check Bounce and Exit Rate Ranges
SELECT COUNT(*) AS Invalid_Rate_Records
FROM trusted_shoppers
WHERE BounceRates < 0
   OR BounceRates > 1
   OR ExitRates < 0
   OR ExitRates > 1;

-- 9. Check Missing Values by Important Columns
SELECT
    SUM(record_id IS NULL) AS Null_Record_ID,
    SUM(store_code IS NULL) AS Null_Store_Code,
    SUM(VisitorType IS NULL) AS Null_Visitor_Type,
    SUM(TrafficType IS NULL) AS Null_Traffic_Type,
    SUM(Revenue IS NULL) AS Null_Revenue
FROM trusted_shoppers;

-- 10. Check Store-Level Record Counts
SELECT
    store_code,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue) AS Total_Purchases
FROM trusted_shoppers
GROUP BY store_code
ORDER BY Total_Sessions DESC;

-- 11. Final Validation Summary
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT record_id) AS Unique_Record_IDs,
    COUNT(DISTINCT source_record_id) AS Unique_Source_IDs,
    SUM(Revenue = 1) AS Purchase_Records,
    SUM(Revenue = 0) AS Non_Purchase_Records
FROM trusted_shoppers;

-- End of Data_Validation.sql
