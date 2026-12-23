-- =====================================================
-- Project: ConversionIQ
-- File: Data_Import.sql
-- Purpose: Import raw and trusted datasets
-- =====================================================

USE `conversioniq_db`;

-- Enable LOCAL INFILE if permitted by your MySQL setup.
SET GLOBAL local_infile = 1;

-- Prevent duplicate loads on re-run
TRUNCATE TABLE raw_shoppers;
TRUNCATE TABLE trusted_shoppers;

-- 1. Import Original TXT Dataset
LOAD DATA LOCAL INFILE
'D:/Hackthon2/ConversionIQ/data/raw/UC02_Shoppers_Raw.txt'
INTO TABLE raw_shoppers
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    record_id,
    source_record_id,
    batch_id,
    store_code,
    session_closed_at,
    Administrative,
    Administrative_Duration,
    Informational,
    Informational_Duration,
    ProductRelated,
    ProductRelated_Duration,
    BounceRates,
    ExitRates,
    PageValues,
    SpecialDay,
    `Month`,
    OperatingSystems,
    Browser,
    Region,
    TrafficType,
    VisitorType,
    Weekend,
    Revenue
);

-- 2. Import Cleaned CSV Dataset
LOAD DATA LOCAL INFILE
'D:/Hackthon2/ConversionIQ/data/processed/UC02_Shoppers_Trusted.csv'
INTO TABLE trusted_shoppers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    record_id,
    source_record_id,
    batch_id,
    store_code,
    session_closed_at,
    Administrative,
    Administrative_Duration,
    Informational,
    Informational_Duration,
    ProductRelated,
    ProductRelated_Duration,
    BounceRates,
    ExitRates,
    PageValues,
    SpecialDay,
    `Month`,
    OperatingSystems,
    Browser,
    Region,
    TrafficType,
    VisitorType,
    Weekend,
    Revenue
);

-- 3. Check Imported Record Counts
SELECT
    'Raw Dataset' AS Dataset,
    COUNT(*) AS Total_Records
FROM raw_shoppers
UNION ALL
SELECT
    'Trusted Dataset',
    COUNT(*)
FROM trusted_shoppers;

-- End of Data_Import.sql
