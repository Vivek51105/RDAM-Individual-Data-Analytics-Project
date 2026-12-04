# RDAM-Individual-Data-Analytics-Project
An individual Data Analytics project using Python and SQL to explore business data, perform exploratory data analysis, build regression models, and generate meaningful insights for data-driven managerial decision-making. 
## Business case
A retail chain sells food, drinks and non-consumables through 10 outlets of four formats (one Grocery Store format and Supermarket Type1, Type2 and Type3). The dataset has one row for each item sold in an outlet (8,523 rows, 1,559 items).

## Business problem
Item-level sales vary from about 33 to about 13,087 sales units, but management does not know which product and outlet characteristics explain the differences, so pricing, shelf-space and outlet-format decisions lack evidence.

## Key business question
*How do item price (MRP), shelf visibility, weight, fat content and the outlet's type and location tier influence item-level sales, and does the effect of MRP on sales depend on the outlet type?*

## Dataset
- **File:** `data/raw/individual_dataset_train.xlsx` (original, unchanged); cleaned copy in `data/processed/`.
- **Source:** https://www.kaggle.com/datasets/mrmorj/big-mart-sales - the data is commonly known as the BigMart sales dataset.
- **Licence:** Other (as stated on the Kaggle dataset page)
- **Data dictionary:** `data/data_dictionary.md`

## Methodology
1. **Descriptive statistics and EDA** - shape, types, missing values, duplicates, IQR outliers; cleaning done on a separate copy (notebooks 01-02).
2. **Visualisation** - 15 charts incl. correlation heatmap (notebook 03).
3. **Regression** - Model 1 (no interaction) and Model 2 (MRP x Outlet_Type and Visibility x Outlet_Type) with `statsmodels` OLS; comparison by R-squared, adjusted R-squared, AIC, BIC, F-test, RMSE, MAE, 80/20 hold-out and nested F-test (notebooks 04-05).
4. **Diagnostics** - residual plots, Breusch-Pagan, Jarque-Bera, robust standard errors (notebook 05).
5. **SQL (SQLite)** - 14 queries using only SELECT, WHERE (AND, OR, IN, BETWEEN, LIKE) and NULL handling (IS NULL, IS NOT NULL, COALESCE); one result exported to Python (notebook 06, `sql/`).

## Key findings
| | Model 1 (no interaction) | Model 2 (with interaction) |
|---|---|---|
| R-squared / adjusted | 0.5623 / 0.5618 | **0.6058 / 0.6050** |
| AIC / BIC | 144,025.20 / 144,102.76 | **143,146.71 / 143,266.57** |
| RMSE / MAE (in-sample) | 1,128.88 / 836.70 | **1,071.42 / 749.84** |
| RMSE / MAE (20% hold-out) | 1,068.59 / 791.94 | **1,016.41 / 713.53** |

- **Outlet type is the biggest driver:** mean item sales are 3,694 (Type3), 2,316 (Type1), 1,996 (Type2) and 340 (Grocery Store).
- **Price effect depends on outlet type (Model 2):** one extra MRP unit is linked to +25.34 sales in Type3, +16.60 in Type1, +14.66 in Type2 and only +2.48 in Grocery Stores.
- Visibility, weight, fat content and location tier are **not significant**.
- Residuals show unequal variance (funnel shape); conclusions hold with robust standard errors. Regression shows association, not causation.
- Recommendations and limitations: see notebook 05 and the Word report.

## Repository structure
```
README.md
requirements.txt
.gitignore
data/        raw/ (original), processed/ (cleaned copy), data_dictionary.md
notebooks/   01_first_look_descriptive_stats, 02_eda_and_cleaning, 03_visualisation,
             04_regression_models, 05_diagnostics_and_recommendations, 06_sql_analysis,
             kaggle_bigmart_sales_analysis (single-file version published on Kaggle)
sql/         01_schema.sql, queries.sql
outputs/     figures/, tables/, sql_results/
```

## How to run
```bash
pip install -r requirements.txt
jupyter notebook          # open the notebooks folder and run 01 -> 06 in order
```
Run notebook 02 before 03, 04 and 05 (it creates the cleaned file). Notebook 06 builds `data/bigmart.db` from the original Excel file.

## Kaggle notebook
https://www.kaggle.com/vivek0511

## Responsible use
No personal data, passwords or keys are stored. The dataset is used under its stated licence. AI-tool use: AI tools, including ChatGPT and Claude, were used during this project for guidance, brainstorming, understanding Python and SQL concepts, debugging code, and improving the structure of the analysis. The dataset analysis, verification of results, and final interpretation were reviewed to ensure accuracy and understanding. AI was used as a supporting tool throughout the project.


