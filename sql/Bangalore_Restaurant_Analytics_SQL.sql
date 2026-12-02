/*
BANGALORE RESTAURANT MARKET ANALYTICS
SQL portfolio script (MySQL)

IMPORTANT:
This is a reconstructed, organised script based on the SQL tasks and
project details available from previous conversations. The exact original
SQL statements from the user's closed MySQL Workbench session were not
recoverable, so this file does NOT claim to be a verbatim export.

Assumptions:
- Database: zomato_analytics
- Table: restaurants
- Power BI import/export table used in the project: unique_restaurants
- Expected fields include:
  name, location, online_order, book_table, rate, votes,
  cost_for_two, cuisines, price_band

If your imported table has different column names, adjust them below.
*/

-- =========================================================
-- 1. DATABASE AND TABLE CHECKS
-- =========================================================

CREATE DATABASE IF NOT EXISTS zomato_analytics;
USE zomato_analytics;

SHOW TABLES;

-- Inspect the imported table structure.
DESCRIBE restaurants;

-- Check the number of records.
SELECT COUNT(*) AS total_restaurants
FROM restaurants;

-- Preview records.
SELECT *
FROM restaurants
LIMIT 10;


-- =========================================================
-- 2. DATA QUALITY AND CLEANING CHECKS
-- =========================================================

-- Check missing values in important fields.
SELECT
    SUM(name IS NULL OR TRIM(name) = '') AS missing_name,
    SUM(location IS NULL OR TRIM(location) = '') AS missing_location,
    SUM(rate IS NULL) AS missing_rate,
    SUM(votes IS NULL) AS missing_votes,
    SUM(cost_for_two IS NULL) AS missing_cost,
    SUM(cuisines IS NULL OR TRIM(cuisines) = '') AS missing_cuisines
FROM restaurants;

-- Check duplicate restaurant/location combinations.
SELECT
    name,
    location,
    COUNT(*) AS duplicate_count
FROM restaurants
GROUP BY name, location
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- Inspect distinct values in categorical fields.
SELECT DISTINCT online_order
FROM restaurants
ORDER BY online_order;

SELECT DISTINCT book_table
FROM restaurants
ORDER BY book_table;

SELECT DISTINCT price_band
FROM restaurants
ORDER BY price_band;

-- Check suspicious or invalid numeric values.
SELECT *
FROM restaurants
WHERE rate < 0
   OR rate > 5
   OR votes < 0
   OR cost_for_two < 0;


-- =========================================================
-- 3. OVERALL RESTAURANT KPIs
-- =========================================================

SELECT
    COUNT(*) AS total_restaurants,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(cost_for_two), 2) AS average_cost_for_two,
    SUM(CASE WHEN LOWER(TRIM(online_order)) = 'yes' THEN 1 ELSE 0 END)
        AS online_order_restaurants,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(TRIM(online_order)) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS online_order_adoption_pct
FROM restaurants;


-- =========================================================
-- 4. RESTAURANT DISTRIBUTION BY LOCATION
-- =========================================================

-- Locations with the most restaurants.
SELECT
    location,
    COUNT(*) AS restaurant_count
FROM restaurants
WHERE location IS NOT NULL
GROUP BY location
ORDER BY restaurant_count DESC
LIMIT 10;

-- Average rating and average cost by location.
SELECT
    location,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(cost_for_two), 2) AS average_cost_for_two,
    SUM(votes) AS total_votes
FROM restaurants
WHERE location IS NOT NULL
GROUP BY location
HAVING COUNT(*) >= 30
ORDER BY average_rating DESC;

-- Locations with relatively high ratings and sufficient sample size.
SELECT
    location,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 0) AS average_votes,
    ROUND(AVG(cost_for_two), 0) AS average_cost_for_two
FROM restaurants
WHERE location IS NOT NULL
GROUP BY location
HAVING COUNT(*) >= 30
ORDER BY average_rating DESC, restaurant_count DESC;


-- =========================================================
-- 5. ONLINE ORDERING ANALYSIS
-- =========================================================

SELECT
    online_order,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(*) FROM restaurants),
        2
    ) AS percentage_of_restaurants
FROM restaurants
GROUP BY online_order
ORDER BY restaurant_count DESC;

-- Online ordering adoption by location.
SELECT
    location,
    COUNT(*) AS restaurant_count,
    SUM(CASE WHEN LOWER(TRIM(online_order)) = 'yes' THEN 1 ELSE 0 END)
        AS online_order_count,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(TRIM(online_order)) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS online_order_adoption_pct
FROM restaurants
WHERE location IS NOT NULL
GROUP BY location
HAVING COUNT(*) >= 30
ORDER BY online_order_adoption_pct DESC;


-- =========================================================
-- 6. TABLE BOOKING ANALYSIS
-- =========================================================

SELECT
    book_table,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurants
GROUP BY book_table
ORDER BY restaurant_count DESC;

-- Table-booking availability by location.
SELECT
    location,
    COUNT(*) AS restaurant_count,
    SUM(CASE WHEN LOWER(TRIM(book_table)) = 'yes' THEN 1 ELSE 0 END)
        AS table_booking_count,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(TRIM(book_table)) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS table_booking_pct
FROM restaurants
WHERE location IS NOT NULL
GROUP BY location
HAVING COUNT(*) >= 30
ORDER BY table_booking_pct DESC;


-- =========================================================
-- 7. PRICE BAND ANALYSIS
-- =========================================================

SELECT
    price_band,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(cost_for_two), 2) AS average_cost_for_two,
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurants
GROUP BY price_band
ORDER BY
    CASE price_band
        WHEN 'Under 300' THEN 1
        WHEN '300-600' THEN 2
        WHEN '600-1000' THEN 3
        WHEN '1000+' THEN 4
        ELSE 5
    END;

-- Create price bands from cost_for_two if needed.
SELECT
    CASE
        WHEN cost_for_two < 300 THEN 'Under 300'
        WHEN cost_for_two < 600 THEN '300-600'
        WHEN cost_for_two < 1000 THEN '600-1000'
        WHEN cost_for_two >= 1000 THEN '1000+'
        ELSE 'Unknown'
    END AS calculated_price_band,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurants
GROUP BY calculated_price_band
ORDER BY
    CASE calculated_price_band
        WHEN 'Under 300' THEN 1
        WHEN '300-600' THEN 2
        WHEN '600-1000' THEN 3
        WHEN '1000+' THEN 4
        ELSE 5
    END;


-- =========================================================
-- 8. CUISINE ANALYSIS
-- Note: cuisines may contain multiple comma-separated cuisines
-- in one row. These queries count the full cuisine string as stored.
-- They do not split multi-cuisine rows into individual cuisines.
-- =========================================================

SELECT
    cuisines,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurants
WHERE cuisines IS NOT NULL
  AND TRIM(cuisines) <> ''
GROUP BY cuisines
ORDER BY restaurant_count DESC
LIMIT 20;

-- Most common cuisine strings.
SELECT
    cuisines,
    COUNT(*) AS restaurant_count
FROM restaurants
WHERE cuisines IS NOT NULL
GROUP BY cuisines
ORDER BY restaurant_count DESC
LIMIT 10;

-- Highest-rated cuisine strings with a minimum sample size.
SELECT
    cuisines,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating
FROM restaurants
WHERE cuisines IS NOT NULL
GROUP BY cuisines
HAVING COUNT(*) >= 20
ORDER BY average_rating DESC
LIMIT 20;


-- =========================================================
-- 9. LOCATION SHORTLIST FOR BUSINESS COMPARISON
-- =========================================================

SELECT
    location,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rate), 2) AS average_rating,
    ROUND(AVG(votes), 0) AS average_votes,
    ROUND(AVG(cost_for_two), 0) AS average_cost_for_two,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(TRIM(online_order)) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS online_order_adoption_pct,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(TRIM(book_table)) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS table_booking_pct
FROM restaurants
WHERE location IN (
    'St. Marks Road',
    'Church Street',
    'Koramangala 4th Block'
)
GROUP BY location
ORDER BY average_rating DESC;


-- =========================================================
-- 10. WINDOW FUNCTION PRACTICE
-- =========================================================

-- Rank locations by average rating.
WITH location_summary AS (
    SELECT
        location,
        COUNT(*) AS restaurant_count,
        AVG(rate) AS average_rating
    FROM restaurants
    WHERE location IS NOT NULL
    GROUP BY location
    HAVING COUNT(*) >= 30
)
SELECT
    location,
    restaurant_count,
    ROUND(average_rating, 2) AS average_rating,
    DENSE_RANK() OVER (ORDER BY average_rating DESC) AS rating_rank
FROM location_summary
ORDER BY rating_rank;

-- Rank restaurants by votes within each location.
SELECT
    name,
    location,
    votes,
    ROW_NUMBER() OVER (
        PARTITION BY location
        ORDER BY votes DESC
    ) AS vote_rank_in_location
FROM restaurants
WHERE location IS NOT NULL;


-- =========================================================
-- 11. PROJECT FINDINGS RECORDED IN PRIOR DISCUSSIONS
-- These are reference figures discussed previously, not outputs
-- guaranteed by running this reconstructed script on another copy.
-- =========================================================

/*
Previously discussed project figures:
- 12,481 unique restaurants in the cleaned Power BI dataset.
- Online ordering adoption: approximately 52.9%.
- Online ordering Yes: 6,597; No: 5,884.
- Overall average rating: approximately 3.63.
- Average cost for two: approximately Rs. 487.29.

Candidate location comparison:
- St. Marks Road: 35 restaurants; avg rating 3.93;
  avg votes 606; avg cost Rs. 754; online adoption 37.14%;
  table booking 25.71%.
- Church Street: 57 restaurants; avg rating 3.90;
  avg votes 847; avg cost Rs. 762; online adoption 54.39%;
  table booking 24.56%.
- Koramangala 4th Block: 133 restaurants; avg rating 3.83;
  avg votes 455; avg cost Rs. 594; online adoption 51.13%;
  table booking 20.30%.

Interpretation limitation:
The dataset does not contain actual restaurant revenue, profit,
rent, orders, or customer demographics. Treat business recommendations
as exploratory hypotheses, not proof of profitability or demand.
*/
