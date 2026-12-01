
-- ============================================================
-- GAMING INDUSTRY INTELLIGENCE
-- Historical Video Game Sales | SQL Analysis
-- ============================================================
-- Database: GamingIndustryBI
-- Dataset: Video Game Sales (Kaggle - Anand Shaw)
-- Purpose: Data validation and historical sales analysis
-- ============================================================
-- Sales values are recorded in millions of software units.

-- ============================================================
-- SECTION 1: DATA VALIDATION
-- ============================================================

-- Query 1.1: Total Record Count

SELECT COUNT(*) AS TotalRecords
FROM dbo.vgsales;

-- Query 1.2: Missing Release Years

SELECT
	COUNT(*) AS MissingYears
FROM dbo.vgsales
WHERE [Year] IS NULL;

-- Query 1.3: NULL and N/A Publisher Values
SELECT
    COUNT(*) - COUNT(Publisher) AS NullPublishers,
    COUNT(CASE WHEN TRIM(Publisher) = 'N/A' THEN 1 END) AS NAPublishers
FROM dbo.vgsales;

-- Query 1.4: Blank Publisher Values

SELECT COUNT(*) AS BlankPublishers
FROM dbo.vgsales
WHERE TRIM(Publisher) = '';


-- ============================================================
-- SECTION 2: PUBLISHER & REGIONAL SALES ANALYSIS
-- ============================================================

-- Query 2.1: Top 10 Publishers by Global Sales

SELECT TOP 10
	Publisher,
	SUM(Global_Sales) AS TotalGlobalSales
FROM dbo.vgsales
GROUP BY Publisher
ORDER BY SUM(Global_Sales) DESC;


-- Query 2.2: Total Sales by Geographic Region

SELECT 
	SUM(NA_Sales) AS NASales,
	SUM(EU_Sales) AS EUSales,
	SUM(JP_Sales) AS JPSales,
	SUM(Other_Sales) AS OtherSales
FROM dbo.vgsales;

-- Query 2.3: Regional Share of Global Sales (%)

SELECT
    ROUND((SUM(NA_Sales) / SUM(Global_Sales)) * 100, 2) AS NAPercentage,
	ROUND((SUM(EU_Sales) / SUM(Global_Sales)) * 100, 2) AS EUPercentage,
	ROUND((SUM(JP_Sales) / SUM(Global_Sales)) * 100, 2) AS JPPercentage,
	ROUND((SUM(Other_Sales) / SUM(Global_Sales)) * 100, 2) AS OtherPercentage
FROM dbo.vgsales;


-- ============================================================
-- SECTION 3: PLATFORM SALES ANALYSIS
-- ============================================================

-- Query 3.1: Platform Sales by Release Year (2000-2015)

SELECT 
	[Year],
	Platform,
	SUM(Global_Sales) AS TotalGlobalSales
FROM dbo.vgsales
WHERE [Year] BETWEEN 2000 AND 2015
GROUP BY [Year], Platform
ORDER BY Year ASC;


-- Query 3.2: Platform Sales Rankings for 2008

SELECT 
	[Year],
	Platform,
	SUM(Global_Sales) AS TotalGlobalSales
FROM dbo.vgsales
WHERE [Year] = 2008
GROUP BY Year, Platform
ORDER BY TotalGlobalSales DESC;

-- ============================================================
-- SECTION 4: ADVANCED SQL ANALYSIS
-- ============================================================

-- Query 4.1: Top 3 Bestselling Game Releases by Genre

WITH RankedGames AS (
    SELECT
        Genre,
        Name,
        Platform,
        Global_Sales AS GlobalSales,
        ROW_NUMBER() OVER (
            PARTITION BY Genre
            ORDER BY Global_Sales DESC, Name ASC, Platform ASC
        ) AS GenreRank
    FROM dbo.vgsales
    WHERE Genre IS NOT NULL
)
SELECT *
FROM RankedGames
WHERE GenreRank <= 3
ORDER BY Genre, GenreRank;