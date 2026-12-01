
import pandas as pd

# ==================================================
# SECTION 1: LOAD AND INSPECT DATA
# ==================================================

df = pd.read_csv("vgsales.csv")

print("=== DATA PREVIEW ===")
print(df.head())


# ==================================================
# SECTION 2: DATA VALIDATION
# ==================================================

print("\n=== DATA VALIDATION ===")

# Check total number of records
print("Total records:", df.shape[0])

# Check missing values
print("Missing release years:", df["Year"].isna().sum())
print("Missing publishers:", df["Publisher"].isna().sum())

# Check for blank publisher names
print("Blank publishers:", (df["Publisher"].str.strip() == "").sum())

# Check for duplicate records
print("Duplicate records:", df.duplicated().sum())


# ==================================================
# SECTION 3: INVESTIGATE MISSING PUBLISHERS
# ==================================================

print("\n=== MISSING PUBLISHER INVESTIGATION ===")

# Display records pandas identifies as missing publishers
print(df[df["Publisher"].isna()].head())

# Reload CSV while preserving original text values
df_raw = pd.read_csv("vgsales.csv", keep_default_na=False)

# Inspect original publisher values for missing records
print(df_raw.loc[df["Publisher"].isna(), ["Name", "Publisher"]].head(10))

# Count publishers labeled "N/A" in the original CSV
print("Publishers labeled N/A:", (df_raw["Publisher"] == "N/A").sum())


# ==================================================
# SECTION 4: PUBLISHER SALES ANALYSIS
# ==================================================

print("\n=== TOP 5 PUBLISHERS BY GLOBAL SALES ===")

# Group by publisher, calculate total software sales, and rank highest to lowest
top_publishers = (
    df.groupby("Publisher")["Global_Sales"]
    .sum()
    .sort_values(ascending=False)
    .head(5)
)

# Display top five publishers (millions of units)
print(top_publishers)

# Export results to CSV
top_publishers.to_csv("top_publishers.csv")


# ==================================================
# SECTION 5: REGIONAL SALES ANALYSIS
# ==================================================

print("\n=== REGIONAL SALES ANALYSIS ===")

# Calculate total software sales for each region
regional_sales = df[
    ["NA_Sales", "EU_Sales", "JP_Sales", "Other_Sales"]
].sum()

# Display regional sales totals (millions of units)
print(regional_sales)

# Export results to CSV
regional_sales.to_csv(
    "regional_sales.csv",
    index_label="Region",
    header=["Sales_Millions"],
    float_format="%.2f",
)
