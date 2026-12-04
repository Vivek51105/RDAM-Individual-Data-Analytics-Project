-- ============================================================================
-- BigMart Sales Analysis - SQL file (SQLite)
-- Student: Vivek Kumar Singh | Roll number: 26PGDM094
-- Table: bigmart_sales  (built from the ORIGINAL Excel file, so real NULLs and
--        the inconsistent fat-content labels are still present)
--
-- SQL scope (as instructed): SELECT, WHERE (AND, OR, IN, BETWEEN, LIKE) and
-- NULL handling (IS NULL, IS NOT NULL, COALESCE) only.
-- No JOIN, GROUP BY, HAVING, aggregate functions, ORDER BY or LIMIT.
--
-- How to use:
--   Option A: run bigmart_analysis.py - it creates data/bigmart.db with this table loaded.
--             Open that file in DB Browser for SQLite -> Execute SQL -> paste any query below.
--   Option B: in DB Browser for SQLite create a new database, run PART 1, then
--             File -> Import -> Table from CSV to load the data into bigmart_sales.
-- ============================================================================

-- ---------------------------- PART 1: TABLE DESIGN ---------------------------
CREATE TABLE IF NOT EXISTS bigmart_sales (
    row_id                     INTEGER PRIMARY KEY,   -- surrogate key (1..8523)
    Item_Identifier            TEXT    NOT NULL,      -- FD = food, DR = drinks, NC = non-consumable
    Item_Weight                REAL,                  -- NULL allowed (missing in raw data)
    Item_Fat_Content           TEXT,                  -- raw labels kept (Low Fat, LF, low fat, Regular, reg)
    Item_Visibility            REAL,                  -- share of display area; 0 = suspicious value
    Item_Type                  TEXT,
    Item_MRP                   REAL    NOT NULL,      -- list price
    Outlet_Identifier          TEXT    NOT NULL,
    Outlet_Establishment_Year  INTEGER,
    Outlet_Size                TEXT,                  -- NULL allowed (missing in raw data)
    Outlet_Location_Type       TEXT,
    Outlet_Type                TEXT,
    Item_Outlet_Sales          REAL    NOT NULL,      -- outcome variable
    UNIQUE (Item_Identifier, Outlet_Identifier)
);

-- ---------------------------- PART 2: QUERIES (Q1-Q14) ------------------------

-- Q1 | SELECT
-- Retrieve the key columns for every record (first look at the table).
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales;

-- Q2 | WHERE (comparison)
-- Which records are extreme high sellers (above the IQR upper bound 6,501.87 found in EDA)?
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Outlet_Sales > 6501.87;

-- Q3 | WHERE + AND
-- BUSINESS QUESTION: how do premium items (MRP above 200) perform in the best format, Supermarket Type3?
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Outlet_Type = 'Supermarket Type3' AND Item_MRP > 200;

-- Q4 | WHERE + AND
-- BUSINESS QUESTION: how do the same premium items (MRP above 200) perform in Grocery Stores?
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Outlet_Type = 'Grocery Store' AND Item_MRP > 200;

-- Q5 | WHERE + OR
-- Which records show very weak sales (below 200) or very cheap items (MRP below 40)?
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Outlet_Sales < 200 OR Item_MRP < 40;

-- Q6 | WHERE + IN
-- Snack, dairy and soft-drink items sold in the two largest-selling supermarket formats.
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Type IN ('Dairy', 'Snack Foods', 'Soft Drinks')
  AND Outlet_Type IN ('Supermarket Type1', 'Supermarket Type3');

-- Q7 | WHERE + BETWEEN
-- Mid-priced items (MRP 100 to 150) with healthy sales (2,000 to 4,000).
SELECT Item_Identifier, Item_Type, Item_MRP, Outlet_Identifier, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_MRP BETWEEN 100 AND 150
  AND Item_Outlet_Sales BETWEEN 2000 AND 4000;

-- Q8 | WHERE + LIKE
-- Data-quality check: records whose fat-content label starts with L (LIKE is not case-sensitive in SQLite).
SELECT Item_Identifier, Item_Fat_Content, Item_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Fat_Content LIKE 'l%';

-- Q9 | WHERE + LIKE + AND
-- Non-consumable items (ID starts with NC) that still carry a low-fat label.
SELECT Item_Identifier, Item_Fat_Content, Item_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Identifier LIKE 'NC%' AND Item_Fat_Content LIKE 'l%';

-- Q10 | NULL - IS NULL
-- Which records have a missing item weight?
SELECT Item_Identifier, Item_Weight, Outlet_Identifier, Outlet_Type
FROM bigmart_sales
WHERE Item_Weight IS NULL;

-- Q11 | NULL - IS NOT NULL
-- Complete records (weight and outlet size both present) in Supermarket Type1.
SELECT Item_Identifier, Item_Weight, Outlet_Identifier, Outlet_Size, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Weight IS NOT NULL AND Outlet_Size IS NOT NULL
  AND Outlet_Type = 'Supermarket Type1';

-- Q12 | NULL - COALESCE
-- Fill gaps for reporting: missing weight -> 12.6 (median weight computed in Python), missing size -> Unknown.
SELECT Item_Identifier, Outlet_Identifier,
       COALESCE(Item_Weight, 12.6)       ,
       COALESCE(Outlet_Size, 'Unknown')  ,
       Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Weight IS NULL OR Outlet_Size IS NULL;

-- Q13 | WHERE (hidden missing)
-- Records where visibility is exactly 0 - a hidden missing value.
SELECT Item_Identifier, Item_Visibility, Outlet_Identifier, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_Visibility = 0;

-- Q14 | WHERE + BETWEEN (exported to Python)
-- BUSINESS QUESTION: premium items (MRP 200 to 270) in all outlet types - exported to CSV and loaded in Python for a chart.
SELECT Item_Identifier, Item_MRP, Item_Visibility, Outlet_Type, Item_Outlet_Sales
FROM bigmart_sales
WHERE Item_MRP BETWEEN 200 AND 270;

