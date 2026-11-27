-- =====================================================
-- PROJECT: Twitter Social Media Analytics Data Warehouse
-- FILE: 02_create_staging.sql
-- PURPOSE: Create and load the raw staging table
-- SOURCE: TWITTER_DWW.PUBLIC.TWITTER_DW
-- TARGET: TWITTER_DWW.STAGING.TWITTER_RAW
-- =====================================================

USE WAREHOUSE HOTEL_WH;

-- Create staging table and copy original records.
-- Re-running this script refreshes staging from source.
-- Original source table is not modified.

CREATE OR REPLACE TABLE
    TWITTER_DWW.STAGING.TWITTER_RAW
AS
SELECT
    USERID,
    FOLLOWERSCOUNT,
    FRIENDSCOUNT,
    TWITT,
    TOPIC,
    ID,
    RETWIT,
    RETWITCOUNT
FROM TWITTER_DWW.PUBLIC.TWITTER_DW;

-- Verify staging table structure
DESC TABLE TWITTER_DWW.STAGING.TWITTER_RAW;

-- Verify staging record count
SELECT COUNT(*) AS STAGING_RECORDS
FROM TWITTER_DWW.STAGING.TWITTER_RAW;

-- Preview staging records
SELECT *
FROM TWITTER_DWW.STAGING.TWITTER_RAW
LIMIT 10;

-- Compare source and staging counts
SELECT
    (SELECT COUNT(*)
     FROM TWITTER_DWW.PUBLIC.TWITTER_DW) AS SOURCE_COUNT,

    (SELECT COUNT(*)
     FROM TWITTER_DWW.STAGING.TWITTER_RAW) AS STAGING_COUNT;

