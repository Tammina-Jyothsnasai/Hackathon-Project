
USE sys;
DROP DATABASE IF EXISTS `conversioniq_db`;

-- 1. Create Database
CREATE DATABASE `conversioniq_db`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

-- 2. Select Database
USE `conversioniq_db`;

-- 3. Create Raw Table
CREATE TABLE IF NOT EXISTS raw_shoppers (
    record_id VARCHAR(100),
    source_record_id VARCHAR(100),
    batch_id VARCHAR(100),
    store_code VARCHAR(100),
    session_closed_at VARCHAR(100),

    Administrative VARCHAR(100),
    Administrative_Duration VARCHAR(100),

    Informational VARCHAR(100),
    Informational_Duration VARCHAR(100),

    ProductRelated VARCHAR(100),
    ProductRelated_Duration VARCHAR(100),

    BounceRates VARCHAR(100),
    ExitRates VARCHAR(100),
    PageValues VARCHAR(100),
    SpecialDay VARCHAR(100),

    `Month` VARCHAR(50),

    OperatingSystems VARCHAR(100),
    Browser VARCHAR(100),
    Region VARCHAR(100),
    TrafficType VARCHAR(100),

    VisitorType VARCHAR(100),
    Weekend VARCHAR(50),
    Revenue VARCHAR(50)
);

-- 4. Create Trusted Table
CREATE TABLE IF NOT EXISTS trusted_shoppers (
    trusted_row_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    record_id VARCHAR(100),
    source_record_id VARCHAR(100),
    batch_id VARCHAR(100),
    store_code VARCHAR(100),

    session_closed_at DATETIME,

    Administrative INT,
    Administrative_Duration DECIMAL(15,4),

    Informational INT,
    Informational_Duration DECIMAL(15,4),

    ProductRelated INT,
    ProductRelated_Duration DECIMAL(15,4),

    BounceRates DECIMAL(15,8),
    ExitRates DECIMAL(15,8),
    PageValues DECIMAL(15,4),
    SpecialDay DECIMAL(10,4),

    `Month` VARCHAR(50),

    OperatingSystems INT,
    Browser INT,
    Region INT,
    TrafficType INT,

    VisitorType VARCHAR(100),
    Weekend TINYINT,
    Revenue TINYINT
);

-- 5. Create Indexes
CREATE INDEX idx_raw_record ON raw_shoppers(record_id);
CREATE INDEX idx_raw_source ON raw_shoppers(source_record_id);
CREATE INDEX idx_trusted_store ON trusted_shoppers(store_code);
CREATE INDEX idx_trusted_visitor ON trusted_shoppers(VisitorType);
CREATE INDEX idx_trusted_traffic ON trusted_shoppers(TrafficType);
CREATE INDEX idx_trusted_revenue ON trusted_shoppers(Revenue);

-- 6. Display Created Tables
SHOW TABLES;

-- End of Database_Creation.sql
