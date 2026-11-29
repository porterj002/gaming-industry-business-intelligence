# SQL Analysis | Gaming Industry Intelligence

## Overview

I used Microsoft SQL Server and SQL Server Management Studio (SSMS) to analyze the historical video game sales dataset used in my [Power BI project](../README.md).

My goal was to build on my SQL skills while independently validating findings from my dashboard and exploring the data in greater detail. The analysis covers data quality, publisher performance, regional sales, platform trends, and game rankings.

**Tools:** SQL Server 2025 Express, SQL Server Management Studio (SSMS), T-SQL

**Database:** `GamingIndustryBI`  
**Table:** `dbo.vgsales`

## Analysis Overview

The project contains 10 SQL queries organized into four sections.

| Section | Analysis | SQL Techniques |
|---|---|---|
| Data Validation | Record counts, missing release years, and missing publisher information | `COUNT(*)`, `WHERE`, `IS NULL`, `TRIM()` |
| Publisher & Regional Sales | Top publishers, regional sales totals, and regional sales percentages | `SUM()`, `GROUP BY`, `TOP`, `ROUND()` |
| Platform Sales | Platform performance across release years and rankings for 2008 | `BETWEEN`, `GROUP BY`, `ORDER BY` |
| Advanced SQL | Top three bestselling game-platform releases within each genre | CTEs, `ROW_NUMBER()`, `PARTITION BY` |

## Key Findings

### Data Quality

Before analyzing sales, I checked the dataset for missing information that could affect the results.

| Validation Check | Result |
|---|---:|
| Total records | 16,598 |
| Missing release years | 271 |
| NULL publisher values | 0 |
| Blank publisher values | 0 |

Approximately 1.6% of records have no release year. While these records cannot be included in year-specific analysis, they can still contribute to overall sales totals and comparisons that do not depend on release year.

The publisher checks found no NULL or blank values, although they do not rule out other data quality issues, such as inconsistent publisher names.

### Sales and Platform Performance

I used SQL to independently validate findings from my Power BI dashboard and investigate platform performance in more detail.

**Findings consistent with the Power BI dashboard:**

- **Publisher rankings:** Nintendo leads recorded global software sales, followed by Electronic Arts and Activision.
- **Regional distribution:** North America accounts for 49.25% of recorded global sales, followed by Europe at 27.29%, Japan at 14.47%, and other regions at 8.94%.

**Additional SQL analysis:**

- **Platform performance:** Among games released in 2008, Wii ranked first with approximately 174.1 million units in recorded global software sales.

Comparing results across SQL and Power BI helped me check the consistency of my calculations while exploring more specific questions about historical platform performance.

## Advanced SQL: Ranking Games by Genre

For my final analysis, I used a Common Table Expression (CTE) and the `ROW_NUMBER()` window function to identify the three highest-selling game-platform releases within each genre.

I used `PARTITION BY Genre` to restart the ranking for each genre, then ordered releases by global sales. I also included game title and platform as secondary sorting criteria to make rankings more consistent when sales values are tied.

The CTE allowed me to calculate the rankings before filtering the results to the top three releases in each genre.

This analysis gave me an opportunity to practice window functions and CTEs, building on the aggregation and filtering techniques used in my earlier queries.

## SQL File

The complete analysis is available in [GamingIndustry_SQL_Analysis.sql](GamingIndustry_SQL_Analysis.sql).

The script contains all 10 queries, organized by analytical purpose and documented with comments.

### Database Setup

I developed the analysis using a local SQL Server 2025 Express instance. The original CSV dataset was imported into a database named `GamingIndustryBI` as the table `dbo.vgsales`.

The SQL script assumes this table already exists. To reproduce the analysis, the original dataset must first be imported into SQL Server using the same table and column names, with appropriate numeric and text data types.

## Data Source and Limitations

**Dataset:** [Video Game Sales — Anand Shaw, Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales)

The dataset contains historical video game sales estimates reported in millions of software units. Each record represents a game-platform release rather than necessarily a unique game title.

Year-based analysis uses game release years, not the calendar years in which copies were sold. Records with missing release years are excluded from year-specific queries.

The dataset has incomplete historical coverage, particularly for more recent releases, so the findings should not be interpreted as a complete picture of the video game industry.
