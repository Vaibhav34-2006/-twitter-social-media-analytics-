-- =====================================================
-- PROJECT: Twitter Social Media Analytics Data Warehouse
-- FILE: 01_create_schema.sql
-- PURPOSE: Create staging and analytics schemas
-- DATABASE: TWITTER_DWW
-- =====================================================

-- Select the existing warehouse
USE WAREHOUSE HOTEL_WH;

-- Select the existing project database
USE DATABASE TWITTER_DWW;

-- Create staging schema
CREATE SCHEMA IF NOT EXISTS STAGING;

-- Create analytics schema
CREATE SCHEMA IF NOT EXISTS ANALYTICS;

-- Verify schema creation
SHOW SCHEMAS IN DATABASE TWITTER_DWW;