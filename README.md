# Gaming Industry Intelligence
### Exploring Historical Video Game Sales with Power BI

## About This Project

I created this project to explore how video game sales have varied across publishers, platforms, and geographic markets over time.

As a Business Analytics student and lifelong video game fan, I wanted to bring together my interest in gaming and the analytical skills I've been developing through my coursework.

The result is a two-page interactive dashboard that looks at the data from two perspectives: overall market performance and historical platform trends.

**Tools used:** Microsoft Power BI, Power Query, DAX

## Dashboard Overview

### 1. Sales Overview

![Sales Overview Dashboard](SalesOverview.png)

The Sales Overview page focuses on which publishers, game titles, and regions account for the largest shares of recorded sales.

It includes:
- Total recorded global sales and game-platform release count
- Top 10 publishers by recorded software sales
- Top 10 bestselling game titles
- Regional sales distribution
- Interactive publisher filtering

**What I found**

Nintendo leads publishers in recorded global software sales, and *Wii Sports* is the highest-selling title in the dataset.

North America represents approximately 49.3% of recorded sales, followed by Europe at 27.3%. These differences illustrate how sales in the dataset are distributed across geographic markets.

The publisher filter allows users to explore individual publishers' game sales while keeping the overall publisher rankings available for comparison.

### 2. Platform Trends

![Platform Trends Dashboard](PlatformTrends.png)

The Platform Trends page examines which platforms accumulated the most recorded game sales and how those sales changed across release years.

It includes:
- Number of distinct platforms
- Top-performing platform for the selected publisher
- Overall platform sales treemap
- Annual sales comparison for the five leading platforms
- Historical game sales by release year

**What I found**

The PlayStation 2 leads cumulative recorded software sales in the dataset, followed by the Xbox 360 and PlayStation 3.

The historical comparison also shows how different platforms reached their strongest recorded sales during different periods. Among the leading platforms, annual sales were particularly concentrated in the late 2000s.

The publisher filter makes it possible to compare a publisher's platform performance while preserving the overall platform rankings as a reference.

## How I Built It

I developed the report in Power BI, using Power Query for data preparation and DAX measures to support calculations and interactive analysis.

Some of the techniques demonstrated include:

- Calculating recorded sales totals and game-platform release counts
- Counting distinct platforms
- Identifying top-performing platforms
- Ranking publishers and game titles by recorded sales
- Comparing sales across geographic regions and release years
- Configuring visual interactions so users can explore publisher-specific results without losing the overall market context

I also included explanatory notes and insights throughout the report to make the findings easier to interpret.

### DAX Measures

I created reusable DAX measures to calculate key metrics and support interactive comparisons across the report.

| Measure | DAX functions | Purpose |
|---|---|---|
| Recorded Global Sales (M) | `SUM()` | Calculates total estimated worldwide software sales in millions of units. |
| Game-Platform Release Count | `COUNTROWS()` | Counts the game-platform release records included in the current filter context. |
| Total Platforms | `DISTINCTCOUNT()` | Counts the number of distinct gaming platforms. |
| Top Platform | `VAR`, `TOPN()`, `VALUES()`, `CONCATENATEX()` | Identifies the platform with the highest recorded software sales for the selected publisher. |

For the Top Platform measure, I used `TOPN()` to rank platforms by recorded global sales and `CONCATENATEX()` to return the leading platform as text for a KPI card. This allows the displayed platform to update when users change the publisher selection.

### Data Preparation with Power Query

I used Power Query to import and prepare the video game sales dataset before building the dashboard.

The preparation process involved four steps:

| Step | Description |
|---|---|
| Source | Imported the original video game sales CSV file. |
| Promoted Headers | Set the first row as column headers. |
| Changed Type | Assigned appropriate data types to all 11 columns, including integers for rank and release year, text for game information, and decimal numbers for regional sales. |
| Replaced Errors | Replaced conversion errors in the `Year` column with null values so records with invalid years could be retained without causing data type errors. |

This preparation allowed me to use numerical sales fields in DAX calculations while keeping categorical fields available for filtering and comparisons.

Records without valid release years are excluded from the year-based visualizations, but remain available for analyses that do not depend on release year.

## Data and Limitations

This project uses a historical video game sales dataset containing information about game titles, platforms, publishers, release years, and estimated regional software sales.

There are several important limitations to consider:

- Sales figures represent estimated video game software sales in millions of units, not hardware console sales.
- Each dataset record represents a game-platform release, so the record count is not necessarily the number of unique games.
- The historical charts focus on releases from 1980 through 2015.
- Records without a release year are excluded from year-based analysis.
- Coverage is incomplete, particularly for later years. The results should not be interpreted as a complete record of the video game industry.

These limitations are important when interpreting trends or comparing performance across time periods.

### Data Source and Attribution

This project uses the [Video Game Sales dataset](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales) published by **Anand Shaw** on Kaggle.

The dataset contains 16,598 records covering video game titles, platforms, publishers, genres, release years, and estimated regional and global software sales.

The original dataset is credited to its Kaggle publisher. The Power BI report, DAX measures, visualizations, and analysis presented here are my own work.

## Viewing the Dashboard

The interactive Power BI report is available in [`Gaming_Industry_Intelligence.pbix`](Gaming_Industry_Intelligence.pbix), with screenshots of both dashboard pages provided above.

The report includes imported data and can be explored without refreshing. Refreshing requires a compatible version of Power BI Desktop and access to the [original Kaggle dataset](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales), with the source file path updated as needed.

## SQL Analysis

I expanded this project with [SQL analysis](sql/README.md) using Microsoft SQL Server and SSMS to validate data quality, examine publisher and regional sales, and explore historical platform performance.

The analysis includes 10 queries demonstrating aggregation, filtering, grouping, CTEs, and window functions. I also compared several SQL results against my Power BI dashboard to check consistency across tools.

## Next Steps

I plan to further expand this project with Python-based data preparation and validation.
