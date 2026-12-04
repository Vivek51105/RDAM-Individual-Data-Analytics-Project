# Data dictionary

**File:** `data/raw/individual_dataset_train.xlsx` (original, never edited) - 8,523 rows x 12 columns.
**Cleaned working copy:** `data/processed/bigmart_clean.csv` - 8,523 rows x 15 columns (created by `notebooks/02_eda_and_cleaning.ipynb`).

Descriptions follow the standard description of this dataset; check them against your dataset page.

| Column | Type | Description | Notes from this project |
|---|---|---|---|
| Item_Identifier | Text (ID) | Unique product ID. Prefix FD = food, DR = drinks, NC = non-consumable | 1,559 distinct items |
| Item_Weight | Numeric | Weight of the product | 1,463 missing (all in outlets OUT019 and OUT027); filled from the same item in other outlets |
| Item_Fat_Content | Categorical | Whether the product is low fat or regular | 5 raw labels (Low Fat, LF, low fat, Regular, reg) -> Low Fat / Regular; NC items -> Non-Edible |
| Item_Visibility | Numeric | Share of the outlet's total display area given to the product | 526 zeros treated as missing and filled |
| Item_Type | Categorical | Product category (16 groups) | Used in EDA only |
| Item_MRP | Numeric | Maximum retail price (list price) of the product | No missing values or outliers |
| Outlet_Identifier | Text (ID) | Unique outlet ID | 10 outlets |
| Outlet_Establishment_Year | Numeric (year) | Year the outlet opened (1985-2009) | Used to derive Outlet_Age |
| Outlet_Size | Categorical | Size of the outlet (Small / Medium / High) | 2,410 missing (OUT010, OUT017, OUT045); filled with the most common size of the same outlet type |
| Outlet_Location_Type | Categorical | City tier of the outlet (Tier 1 / 2 / 3) | |
| Outlet_Type | Categorical | Grocery Store or Supermarket Type1 / Type2 / Type3 | Key driver of sales |
| Item_Outlet_Sales | Numeric | Sales of the product in the outlet (**outcome variable**) | Right-skewed; 186 IQR outliers kept |

## Columns added in the cleaned file
| Column | Meaning |
|---|---|
| Outlet_Age | 2013 minus Outlet_Establishment_Year |
| Item_Outlet_Sales_outlier | 1 if the sales value is outside the IQR fences (flag only) |
| Item_Visibility_outlier | 1 if the (cleaned) visibility is outside the IQR fences (flag only) |
