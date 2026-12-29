# Milano Pasta: Sales Analytics with SQL Server and Power BI

An end-to-end analysis of a pasta manufacturer's sales data. The raw file arrived as one Excel sheet, was cleaned and modelled in SQL Server, reshaped into a star schema, and turned into a three-page Power BI dashboard connected through DirectQuery.

The work that mattered was the cleaning and the model: getting a messy operational export into a state where the questions in the project brief could be answered with numbers that hold up.

## 1. The Problem

A pasta manufacturer had its sales data in a single, messy Excel export — one row per order line, with inconsistent dates, missing values, and impossible numbers. The data could not be trusted for reporting until it was cleaned, modelled, and visualised.

## 2. Defining Everything

### The Data

A single sheet, one row per order line, covering orders, customers, products, branches, sales reps, channels, payment terms, quantity, unit price, unit cost, discount, and sales amount.

### Business Questions

The questions in the project brief — to be answered by product, customer, branch, sales rep, channel, region, and time — once the data was clean enough to trust.

### Tools & Technologies

- **SQL Server** — Data cleaning and modelling
- **SQL (T-SQL)** — Column-by-column checks, transformations, and star-schema build
- **Power BI** — Three-page dashboard, connected through DirectQuery
- **DAX** — Measures and KPIs
- **Excel** — Raw data source

## 3. The Solution

### Step 1. Cleaning in SQL Server

Loaded into a new `MILANO_PASTA` database with the Import and Export Wizard, then worked column by column, checking each one before deciding on a fix.

| Column | Problem found | Fix |
| --- | --- | --- |
| Order_ID | Checked for NULLs and duplicates | None found, column left as is |
| Order_Date | Four different formats (`YYYY-MM-DD`, `DD-MM-YY`, `MM/DD/YYYY`, and unseparated) | Split into parts with `LEFT` / `SUBSTRING` / `RIGHT`, rebuilt into a new `Order_Date_Clean` column, then cast to `DATE` |
| Customer_ID | NULLs | Recovered by self-joining on `Customer_Name`, and by phone number for the two remaining cases |
| Customer_Name | NULLs, mixed case, trailing spaces | Trimmed, uppercased, NULLs recovered by self-joining on `Customer_ID` |
| Product | One product name was missing a character, which split it into two products | Corrected, bringing the product count to its real value |
| Category | Checked for whitespace and stray values | No issues |
| Channel | NULLs plus inconsistent names (`Wholesaler`, `super market`) | Standardised the names, then filled NULLs with the most frequent value |
| Region | NULLs plus `Alex` alongside `Alexandria`, mixed case | Standardised, uppercased, NULLs filled with the most frequent value |
| Price, quantity, cost, discount | Impossible numbers | Investigated and corrected |

### Step 2. Data Modelling

Reshaped the cleaned data into a star schema: **10 dimension tables and 1 fact table**, so sales could be analysed by product, customer, branch, sales rep, channel, region, and time.

### Step 3. Dashboard (Power BI)

Built a three-page Power BI dashboard connected through DirectQuery, so the dashboard reflects the modelled data in SQL Server.

## 4. Key Results / Insights

- A messy single-sheet export turned into a clean, trustworthy star schema
- Order dates standardised across four different formats
- Customer, product, channel, and region inconsistencies identified and corrected
- A three-page dashboard that answers the business questions from the project brief with numbers that hold up

## 5. Repository Structure

```text
README.md
sql/
  01_data_cleaning.sql     # Import and cleaning in SQL Server
  02_data_modeling.sql     # Star schema: 10 dimensions and 1 fact table
powerbi/
  Milano_Pasta_Sales.pbix  # Three-page Power BI dashboard
images/                    # Screenshots of each stage
docs/
  process-notes-ar.docx    # Working notes, written while doing it (Arabic)
```

## 6. How to View / Run

1. Run `sql/01_data_cleaning.sql`, then `sql/02_data_modeling.sql`, in SQL Server to reproduce the cleaning and modelling.
2. Open `powerbi/Milano_Pasta_Sales.pbix` in Power BI Desktop to explore the dashboard.
3. Browse the screenshots in `images/` for a quick overview of each stage.

---

## Author

**Mohamed Helal** — Data Analyst, Cairo, Egypt

- Portfolio: https://mohmaednasser.github.io/
- LinkedIn: https://www.linkedin.com/in/mohamed-helal-data
- Email: nasserhelal34@gmail.com
