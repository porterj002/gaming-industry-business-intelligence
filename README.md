# Gaming Industry Intelligence

### Video Game Sales Analysis | Power BI, SQL & Python

I'm a Business Analytics student and a lifelong video game fan, so I wanted to build a project around an industry I'm interested in.

I used a historical video game sales dataset to explore which publishers and platforms performed best, how sales differed across regions, and how those patterns varied by game release year.

The project started as a **two-page Power BI dashboard** and expanded into SQL and Python analysis.

**Tools:** Power BI · Power Query · DAX · SQL Server · Python (pandas)

[Power BI report](Gaming_Industry_Intelligence.pbix) · [SQL analysis](sql/README.md) · [Python analysis](python/README.md)

Games released in the late 2000s account for some of the highest cumulative sales totals in the dataset.


## Power BI Dashboard

### 1. Sales Overview

![Sales Overview Dashboard](SalesOverview.png)

This page looks at overall sales performance, including:

- Top 10 publishers and bestselling games
- Global software sales and game-platform release count
- Regional sales distribution
- Interactive publisher filtering

**A few findings:**

Nintendo leads publishers in estimated global software sales, with *Wii Sports* ranking as the bestselling individual game title in the dataset.

North America accounts for approximately **49.3%** of recorded sales, followed by Europe at **27.3%**.

The publisher filter lets users explore specific companies while keeping the overall rankings visible for comparison.

### 2. Platform Trends

![Platform Trends Dashboard](PlatformTrends.png)

This page focuses on platform performance and historical trends, including:

- Highest-selling gaming platforms
- Sales comparisons across release years
- Total number of distinct platforms
- Top-performing platform for a selected publisher

**A few findings:**

The PlayStation 2 has the highest cumulative software sales in the dataset, followed by the Xbox 360 and PlayStation 3.

The historical charts also show how the strongest periods differed between platforms, with many of the leading platforms' game releases concentrated in the late 2000s.

## How I Built It

I used **Power Query** to prepare the CSV data, including assigning data types and handling invalid release-year values.

Some records had missing or invalid years. Rather than deleting those games, I replaced year conversion errors with null values. This allowed me to keep the records for overall sales analysis while excluding them from charts that require a valid release year.

### DAX Measures

I created DAX measures to calculate the main dashboard metrics and support interactive filtering.

| Measure | Main DAX Functions | What It Does |
|---|---|---|
| Recorded Global Sales (M) | `SUM()` | Calculates total estimated software sales |
| Game-Platform Release Count | `COUNTROWS()` | Counts records in the current filter context |
| Total Platforms | `DISTINCTCOUNT()` | Counts unique gaming platforms |
| Top Platform | `VAR`, `TOPN()`, `VALUES()`, `CONCATENATEX()` | Finds the highest-selling platform for the selected publisher |

One of the more interesting measures to build was **Top Platform**. I used `TOPN()` to identify the highest-selling platform and `CONCATENATEX()` to display its name in a KPI card. The result updates when a different publisher is selected.

I also configured visual interactions so that users can filter publisher-specific results without losing the overall market comparisons.

## SQL & Python Analysis

After building the dashboard, I wanted to see how I could analyze the same data using other tools.

**[SQL Analysis](sql/README.md)**

Using SQL Server and SSMS, I wrote 10 queries covering data validation, publisher and regional sales, platform performance, CTEs, and window functions. I also compared results with Power BI to check consistency.

**[Python Analysis](python/README.md)**

Using Python and pandas, I checked the dataset for missing values and duplicates, calculated publisher and regional sales totals, and exported the results to CSV files.

One interesting issue I found was that pandas reported **58 missing publishers**, while SQL Server reported zero. After investigating the original CSV, I found that the publisher names were recorded as `"N/A"`. Pandas interpreted these as missing values, while SQL Server had imported them as text.

## Data Source & Limitations

**Dataset:** [Video Game Sales — Anand Shaw, Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales)

The dataset contains **16,598 game-platform records** with information about titles, publishers, platforms, genres, release years, and regional software sales.

A few things to keep in mind:

- Sales are estimated cumulative **software units sold (millions)**, not revenue or console hardware sales.
- Each record represents a game on a specific platform, so a title can appear multiple times.
- The historical charts focus on release years from 1980 through 2015. Release year does not tell us when the sales occurred.
- The dataset is incomplete, especially for more recent years, and shouldn't be treated as a complete picture of the gaming industry.

## Project Files

| File / Folder | Contents |
|---|---|
| [Gaming_Industry_Intelligence.pbix](Gaming_Industry_Intelligence.pbix) | Interactive Power BI report |
| `SalesOverview.png` | Sales Overview dashboard screenshot |
| `PlatformTrends.png` | Platform Trends dashboard screenshot |
| [sql/](sql/README.md) | SQL queries and documentation |
| [python/](python/README.md) | Python script, CSV outputs, and documentation |

**To explore the dashboard:** Download the `.pbix` file and open it in Power BI Desktop. The data is already imported, so you can explore the report without refreshing it. To refresh the source data, update the CSV file path in Power Query.

