# Python Analysis | Gaming Industry Intelligence

I used Python and pandas to analyze the same video game sales dataset from my [Power BI and SQL project](../README.md).

I wanted to get more comfortable working with pandas and see how Python could help with data validation and analysis. I focused on checking data quality, comparing sales by publisher and region, and exporting the results to CSV files.

**Tools:** Python · pandas · Thonny IDE

## What I Analyzed

The dataset contains **16,598 game-platform records** with information about titles, publishers, release years, and estimated software sales.

My Python script covers three main areas:

| Area | What I Did | Python / pandas Skills |
|---|---|---|
| Data Validation | Checked missing values, blank publishers, and duplicates | `isna()`, `sum()`, `duplicated()`, `str.strip()` |
| Publisher Sales | Ranked the five highest-selling publishers | `groupby()`, `sum()`, `sort_values()`, `head()` |
| Regional Sales | Calculated software sales across four regions | Column selection, `sum()`, `to_csv()` |

## Key Findings

### Data Quality

I started by checking the dataset for missing information and duplicate records.

| Check | Result |
|---|---:|
| Total records | 16,598 |
| Missing release years | 271 |
| Missing publishers | 58 |
| Blank publisher names | 0 |
| Duplicate records | 0 |

One interesting issue came up when I compared these results with my [SQL analysis](../sql/README.md).

In SQL Server, I had found zero `NULL` publisher values, but pandas reported **58 missing publishers**. After looking at the original CSV, I discovered that those entries were labeled `"N/A"`.

Pandas automatically interpreted `"N/A"` as missing data, while SQL Server had imported it as text. I used `keep_default_na=False` to preserve the original values and confirm what was happening.

This helped me better understand why data validation can produce different results across tools.

### Top Five Publishers

I used `groupby()` and `sum()` to calculate total global software sales by publisher, then sorted the results to find the top five.

| Publisher | Sales (Millions of Units) |
|---|---:|
| Nintendo | 1,786.56 |
| Electronic Arts | 1,110.32 |
| Activision | 727.46 |
| Sony Computer Entertainment | 607.50 |
| Ubisoft | 474.72 |

Nintendo ranked first, consistent with what I found in Power BI and SQL.

The publisher rankings exclude records with missing publisher information.

### Regional Sales

I also calculated total software sales for the four geographic regions included in the dataset.

| Region | Sales (Millions of Units) |
|---|---:|
| North America | 4,392.95 |
| Europe | 2,434.13 |
| Japan | 1,291.02 |
| Other regions | 797.75 |

North America had the highest recorded software sales, followed by Europe, Japan, and other regions.

Both sales analyses were exported to CSV files for easier access.

## Project Files

| File | Description |
|---|---|
| [video_game_sales_analysis.py](video_game_sales_analysis.py) | Python script for data validation and sales analysis |
| [top_publishers.csv](top_publishers.csv) | Top five publishers by global software sales |
| [regional_sales.csv](regional_sales.csv) | Regional software sales totals |

## How to Run

1. Download `vgsales.csv` from the [Video Game Sales dataset on Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales).
2. Place `vgsales.csv` in the `python/` folder alongside `video_game_sales_analysis.py`.
3. Open a terminal in the `python/` folder and run:

   ```powershell
   python -m pip install pandas
   python video_game_sales_analysis.py
   ```

The script prints the data validation results and sales summaries, then writes `top_publishers.csv` and `regional_sales.csv` to the same folder.
## Dataset & Limitations

**Source:** [Video Game Sales — Anand Shaw, Kaggle](https://www.kaggle.com/datasets/anandshaw2001/video-game-sales)

A few things to keep in mind:

- Sales are estimated cumulative software units sold, measured in millions, not revenue.
- The dataset includes separate records for games released on different platforms.
- Release year does not indicate when the recorded sales occurred.
- Publisher rankings exclude records with missing publisher information.
- The dataset is historical and incomplete, particularly for more recent releases.

This analysis is part of my larger [Gaming Industry Intelligence project](../README.md), which also includes Power BI dashboards and SQL analysis.
