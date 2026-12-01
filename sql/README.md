# SQL Analysis | Gaming Industry Intelligence

I used SQL Server to validate a dataset of 16,598 video game releases, analyze sales by publisher, region, and platform, and rank game releases within each genre. I used the same dataset in my [Power BI dashboard](../README.md) to compare results across tools.

**[View the SQL analysis script](GamingIndustry_SQL_Analysis.sql)**

**Tools** · SQL Server 2025 Express · SSMS · T-SQL

## What I Analyzed

The script contains **10 queries** covering four areas.

| Area | What I Looked At | SQL Skills |
|---|---|---|
| Data Validation | Record counts and missing values | `COUNT()`, `IS NULL`, `TRIM()` |
| Publisher & Regional Sales | Publisher rankings and regional sales shares | `SUM()`, `GROUP BY`, `ROUND()`, `TOP` |
| Platform Sales | Sales by release year and platform rankings for 2008 | `BETWEEN`, `GROUP BY`, `ORDER BY` |
| Game Rankings by Genre | Top three game-platform releases per genre | CTEs, `ROW_NUMBER()`, `PARTITION BY` |

## Key Findings

### Data Quality

| Check | Result |
|---|---:|
| Total records | 16,598 |
| Missing release years | 271 |
| SQL `NULL` publishers | 0 |
| Blank publishers | 0 |
| Publishers labeled `N/A` | 58 |

About **1.6% of records** had no release year. I kept those records in the overall sales totals and excluded them from release-year analysis.

When I compared the results with my [Python analysis](../python/README.md), pandas flagged **58 missing publishers**. I traced the difference to the source CSV, where those entries were labeled `N/A`. SQL Server imported `N/A` as text, while pandas interpreted it as a missing value.

### Publisher, Regional & Platform Sales

- **Publisher rankings.** Nintendo led in recorded global software sales, followed by Electronic Arts and Activision. The same three publishers ranked in that order in Power BI.
- **Regional sales.** North America accounted for **49.25% of the recorded global sales total**, followed by Europe (27.29%), Japan (14.47%), and other regions (8.94%). The SQL query uses `Global_Sales` as its denominator. The Power BI donut uses the sum of the four regional sales totals.
- **2008 platform rankings.** Wii games released in 2008 accounted for approximately **174.1 million units** in cumulative global software sales, the highest total of any platform for that release year.

## Using CTEs and Window Functions

I used `ROW_NUMBER()` with `PARTITION BY Genre` to rank game-platform releases by global sales within each genre. The query sorts by game name and platform when sales are tied, then uses a common table expression (CTE) to return the top three rows per genre.

## SQL File & Setup

1. Download `vgsales.csv` from the [Video Game Sales dataset on Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales).
2. In SSMS, create a database named `GamingIndustryBI` and import the CSV into `dbo.vgsales`, using the first row as column headers. Set `Year` to `smallint` and store missing years as `NULL`. Use `decimal(18,10)` for the five sales columns and preserve `N/A` in `Publisher` as text.
3. Confirm that the imported table contains **16,598 records** and **271 missing release years**.
4. With `GamingIndustryBI` selected in SSMS, open and run [GamingIndustry_SQL_Analysis.sql](GamingIndustry_SQL_Analysis.sql).

## Dataset & Limitations

- Sales figures represent estimated cumulative **software units sold, in millions**.
- Each record represents a game-platform release, so the same title can appear on multiple platforms.
- Release year identifies when a game came out. Sales totals are cumulative for games released that year.
- Coverage is incomplete, especially for more recent releases.

**Dataset source** · [Video Game Sales — Anand Shaw, Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales)
