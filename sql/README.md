# SQL Analysis | Gaming Industry Intelligence

I used SQL Server and SSMS to explore the same video game sales dataset from my [Power BI dashboard](../README.md).

I wanted to practice writing SQL independently, check whether my results matched Power BI, and look into some questions that weren't covered in the dashboard.

**Tools:** SQL Server 2025 Express · SSMS · T-SQL  
**Database:** `GamingIndustryBI`  
**Table:** `dbo.vgsales`

## What I Analyzed

I wrote **10 SQL queries** covering four areas:

| Area | What I Looked At | SQL Skills |
|---|---|---|
| Data Validation | Missing values and record counts | `COUNT()`, `WHERE`, `IS NULL`, `TRIM()` |
| Publisher & Regional Sales | Publisher rankings and regional sales shares | `SUM()`, `GROUP BY`, `ROUND()`, `TOP` |
| Platform Sales | Platform performance and 2008 rankings | `BETWEEN`, `GROUP BY`, `ORDER BY` |
| Game Rankings by Genre | Top three game-platform releases per genre | CTEs, `ROW_NUMBER()`, `PARTITION BY` |

## Key Findings

### Data Quality

I started by checking the dataset for missing information before running the sales queries.

| Check | Result |
|---|---:|
| Total records | 16,598 |
| Missing release years | 271 |
| NULL publishers | 0 |
| Blank publishers | 0 |

Around **1.6% of records** are missing a release year. I kept these records in the dataset because they can still be used for analyses that don't depend on the year.

One thing I discovered later while working with [Python and pandas](../python/README.md) was that **58 publisher entries actually contain `"N/A"`**. SQL Server had imported these as text rather than `NULL` values, which explains why my original SQL checks didn't identify them as missing.

### Publisher, Regional & Platform Sales

My SQL results matched the main findings from Power BI:

- **Top publishers:** Nintendo ranked first in global software sales, followed by Electronic Arts and Activision.
- **Regional sales:** North America accounted for 49.25% of recorded sales, followed by Europe (27.29%), Japan (14.47%), and other regions (8.94%).
- **2008 platform releases:** Games released for the Wii in 2008 had approximately 174.1 million units in cumulative global software sales, the highest among platforms for that release year.

These comparisons helped me verify that my SQL queries and Power BI measures were producing consistent results.

## Using CTEs and Window Functions

One of the more challenging parts of this analysis was writing a query to find the **three bestselling game-platform releases within each genre**.

I used a Common Table Expression (CTE) with `ROW_NUMBER()` to rank games within their genres.

The main techniques were:

- `PARTITION BY Genre` to restart the ranking for each genre.
- `ORDER BY Global_Sales DESC` to rank the highest-selling releases first.
- Additional sorting by game name and platform to handle ties consistently.
- Filtering the CTE results to return the top three releases per genre.

I had previously worked with grouping and aggregation in class, so this was a good opportunity to practice more advanced SQL and build on those skills.

## SQL File & Setup

**[View the complete SQL analysis](GamingIndustry_SQL_Analysis.sql)**

The file includes all 10 queries, organized into sections with comments explaining their purpose.

I developed the project using a local SQL Server 2025 Express instance.

To reproduce the analysis:

1. Download the [original video game sales dataset](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales).
2. Import the CSV into SQL Server.
3. Create a database named `GamingIndustryBI` with the table `dbo.vgsales`, using the appropriate column names and data types.
4. Open `GamingIndustry_SQL_Analysis.sql` in SSMS and run the queries.

The SQL file assumes the table has already been created and populated.

## Dataset & Limitations

**Source:** [Video Game Sales — Anand Shaw, Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales)

The dataset contains estimated historical video game software sales, measured in millions of units.

A few limitations are worth noting:

- Sales figures represent cumulative software units sold, not revenue or console hardware sales.
- Each record represents a game-platform release, so the same title can appear multiple times.
- Release years are not the years in which the recorded sales occurred.
- Records without a valid release year are excluded from year-specific analysis.
- The dataset is incomplete, especially for more recent releases.

This SQL analysis is part of my larger [Gaming Industry Intelligence project](../README.md), which also includes Power BI dashboards and Python analysis.
