# Milano Pasta: Sales Analytics with SQL Server and Power BI

An end-to-end analysis of a pasta manufacturer's sales data. The raw file arrived as one Excel sheet, was cleaned and modeled in SQL Server, reshaped into a star schema, and turned into a three-page Power BI dashboard connected through DirectQuery.

The work that mattered was the cleaning and the model: getting a messy operational export into a state where the questions in the project brief could be answered with numbers that hold up.

## Contents

```
sql/01_data_cleaning.sql     Import and cleaning in SQL Server
sql/02_data_modeling.sql     Star schema: 10 dimensions and 1 fact table
powerbi/Milano_Pasta_Sales.pbix
images/                      Screenshots of each stage
docs/process-notes-ar.docx   My working notes, written while doing it (Arabic)
```

## 1. The data

A single sheet, one row per order line, covering orders, customers, products, branches, sales reps, channels, payment terms, quantity, unit price, unit cost, discount and sales amount.

The export was dirty in predictable ways: order dates in four different formats, NULLs spread across most descriptive columns, and impossible numbers in the price, quantity, cost and discount columns.

## 2. Cleaning in SQL Server

Loaded into a new `MILANO_PASTA` database with the Import and Export Wizard, then worked column by column, checking each one before deciding on a fix.

| Column | Problem found | Fix |
| --- | --- | --- |
| Order_ID | Checked for NULLs and duplicates | None found, column left as is |
| Order_Date | Four different formats (`YYYY-MM-DD`, `DD-MM-YY`, `MM/DD/YYYY`, and unseparated) | Split into parts with `LEFT`/`SUBSTRING`/`RIGHT`, rebuilt into a new `Order_Date_Clean` column, then cast to `DATE` |
| Customer_ID | NULLs | Recovered by self-joining on `Customer_Name`, and by phone number for the two remaining cases |
| Customer_Name | NULLs, mixed case, trailing spaces | Trimmed, uppercased, NULLs recovered by self-joining on `Customer_ID` |
| Product | One product name was missing a character, which split it into two products | Corrected, bringing the product count to its real value |
| Category | Checked for whitespace and stray values | No issues |
| Channel | NULLs plus inconsistent names (`Wholesaler`, `super market`) | Standardized the names, then filled NULLs with the most frequent value |
| Region | NULLs plus `Alex` alongside `Alexandria`, mixed case | Standardized, uppercased, NULLs filled with the most frequent value |
| Sales_Rep | NULLs | Filled with the most frequent rep, after checking the customer history |
| Customer_Segment | NULLs | Recovered by self-joining on `Customer_ID` |
| Branch_Name and Branch_Address | NULLs in each, and each can identify the other | Filled the missing branch name from the address, and the missing address from the branch name |
| Quantity | Negative values, and values far outside the normal range | `ABS` for the negatives, then recomputed as `Sales_Amount / Unit_Price` where the value was implausible |
| Unit_Price | NULLs, zeros and negatives | Rebuilt from `Sales_Amount / Quantity` where possible, negatives made positive, the single zero corrected |
| Discount_Pct | Values of 150 and 999, NULLs, negatives, and a mix of whole numbers and fractions | Corrected the outliers, filled NULLs, then normalized everything to a fraction so 5 becomes 0.05 |
| Cost | NULLs, and stored as a line total rather than a unit cost | Filled the missing value, then divided by quantity to get unit cost |
| Sales_Amount | Inconsistent with the discount column | Rebuilt to include the discount before recalculating quantity |

Every step is in `sql/01_data_cleaning.sql`, in the order it was done, with the checks next to the fixes.

## 3. Star schema

`sql/02_data_modeling.sql` builds the analytical model from the cleaned table:

**Fact table:** `FACT` with order, quantity, unit cost, unit price and discount, plus the dimension keys.

**Dimensions:** Customer, Product, Category, Date, Branch, Order City, Sales Person, Account Manager, Channel, Payment.

Each dimension is built as `SELECT DISTINCT` from the cleaned table, with an `IDENTITY` surrogate key added. The fact table is then joined back on the natural keys to resolve the surrogate ones.

![Star schema in SQL Server](images/04-star-schema-ssms.png)

## 4. Power BI

The model is connected to SQL Server through **DirectQuery**, so the dashboard reads the modeled tables directly instead of importing a copy.

Measures built for the brief:

- Total sales before discount
- Total sales after discount
- Total cost
- Total profit
- Discount value
- Sales and profit by month and by year
- Year over year growth
- Average order value
- Profit margin
- Top customers and top products

The report is three pages, one per question area:

**Sales performance:** totals, sales by month and year, best sales rep, sales by region and by branch.

**Profit performance:** profit and margin, profit by category, and two scatter plots comparing discount against quantity and discount against profit.

**Customers performance:** customer counts, top 10 customers by sales, sales by payment terms, and customer segmentation.

![Sales performance](images/07-dashboard-sales-performance.png)

![Profit performance](images/08-dashboard-profit-performance.png)

![Customers performance](images/09-dashboard-customers-performance.png)

## 5. Screenshots of each stage

| | |
| --- | --- |
| ![Excel source](images/01-excel-source.png) | ![Import destination](images/02-import-destination.png) |
| ![Import success](images/03-import-success.png) | ![DirectQuery connection](images/05-directquery-connection.png) |

![Power BI model view](images/06-powerbi-model-view.png)

## Tools

SQL Server, SQL Server Management Studio, Power BI Desktop (DAX, DirectQuery), Excel.
