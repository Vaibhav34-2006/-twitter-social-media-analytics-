
-- ============================================
-- TWITTER DATA WAREHOUSE
-- 07 - BASIC SQL QUERIES
-- ============================================

USE WAREHOUSE HOTEL_WH;
USE DATABASE TWITTER_DWW;
USE SCHEMA ANALYTICS;

-- 1. Display all records from Fact Table
SELECT *
FROM FACT_TWEET;

-- 2. Display first 10 tweet records
SELECT *
FROM FACT_TWEET
LIMIT 10;

-- 3. Count total number of tweets
SELECT COUNT(*) AS TOTAL_TWEETS
FROM FACT_TWEET;

-- 4. Display all topics
SELECT *
FROM DIM_TOPIC;

-- 5. Display first 10 users
SELECT *
FROM DIM_USER
LIMIT 10;

-- 6. Find tweets that have been retweeted
SELECT *
FROM FACT_TWEET
WHERE RETWIT = TRUE;

-- 7. Find tweets with zero retweet count
SELECT *
FROM FACT_TWEET
WHERE RETWIT_COUNT = 0;

-- 8. Find tweets with more than 1000 followers
SELECT *
FROM FACT_TWEET
WHERE FOLLOWERS_COUNT > 1000;

-- 9. Count tweets topic-wise
SELECT
    T.TOPIC_NAME,
    COUNT(F.TWEET_ID) AS TOTAL_TWEETS
FROM FACT_TWEET F
JOIN DIM_TOPIC T
    ON F.TOPIC_KEY = T.TOPIC_KEY
GROUP BY T.TOPIC_NAME
ORDER BY TOTAL_TWEETS DESC;

-- 10. Display top 10 tweets by retweet count
SELECT
    TWEET_ID,
    TWEET_TEXT,
    RETWIT_COUNT
FROM FACT_TWEET
ORDER BY RETWIT_COUNT DESC
LIMIT 10;
