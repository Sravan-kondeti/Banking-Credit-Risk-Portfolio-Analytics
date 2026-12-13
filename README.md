# Banking Credit Risk & Portfolio Analytics

An end-to-end business intelligence portfolio project using SQL Server and Power BI to analyze lending activity, credit risk, financial performance, and borrower characteristics across 38,576 loan applications issued in 2021.

## Business objectives

- Monitor loan volume, funded capital, collections, interest rates, and debt-to-income ratios.
- Identify credit risk patterns across loan grades, purposes, and borrower segments.
- Track monthly funding trends and compare funded amounts with payments received.
- Demonstrate state-based access controls for regional managers.

## Executive summary

| KPI | Result |
| --- | ---: |
| Total loan applications | 38,576 |
| Total funded amount | $435,757,075 |
| Total amount received | $473,070,933 |
| Average interest rate | 12.05% |
| Average debt-to-income ratio | 13.33% |
| Good loan applications | 33,243 (86.18%) |
| Charged-off loan applications | 5,333 (13.82%) |
| Payment-to-funded ratio | 108.56% |

Good loans include Fully Paid and Current loans for this project. The payment-to-funded ratio measures total payments relative to funded principal; it is not a measure of net profit or investment return.

## Dashboard pages

### 1. Executive Overview
Portfolio KPIs, monthly application trends, loan status composition, loan purposes, and credit grades.

### 2. Credit Risk Analysis
Good and bad loan metrics, charged-off rates by grade and purpose, and a conditionally formatted risk exposure matrix. Risk categories are A–B (low), C–D (medium), and E–G (high).

### 3. Financial Performance
Funded versus received amounts by issue month, month-over-month funding growth, funding by loan purpose, and loan status performance. Payments are grouped by the loan's issue month, not the actual payment transaction month.

### 4. Customer Analytics
Borrower income, average loan amounts, home ownership, employment length, and charged-off rates by income verification status.

## Architecture and tools

`CSV → SQL Server staging table → Cleaned table → SQL view → Power Query → Power BI semantic model → Interactive reports`

- **SQL Server / SSMS:** staging, data quality checks, aggregations, CASE expressions, CTEs, window functions, and reusable SQL view.
- **Power Query (M):** data types, text cleanup, calculated risk categories, term conversion, and SQL source integration.
- **Power BI / DAX:** fact and dimension modeling, KPI measures, time intelligence, slicers, conditional formatting, and row-level security (RLS).
- **Data model:** `fact_loans`, `Dim_Date`, `Dim_Grade`, `Dim_Purpose`, and `Dim_State`.

## Data quality and validation

- Verified 38,576 imported loan records and no duplicate loan IDs.
- Replaced 1,433 missing employment titles with `Unknown` in a separate cleaned table while preserving the raw data.
- Reconciled the five executive KPI totals between SQL Server and Power BI at the displayed precision.
- Corrected date-type conversion errors after migrating from CSV to SQL Server; the final Power BI load reported zero errors.
- Verified the Illinois state slicer returned 1,486 loan applications.

## Row-level security

Three static RLS roles were configured and tested individually in Power BI Desktop using **View as**.

| Role | DAX filter on `fact_loans` | Observed applications |
| --- | --- | ---: |
| Illinois_Manager | `[address_state] = "IL"` | 1,486 |
| California_Manager | `[address_state] = "CA"` | ~6.89K |
| Texas_Manager | `[address_state] = "TX"` | ~2.60K |

These are demonstration roles; production role assignments in the Power BI service are not part of this project.

## Selected business insights

- The observed charged-off rate is 13.82% across the full portfolio.
- Higher-risk credit grades show higher observed charged-off rates. The high-risk category has a 26.65% rate versus 8.87% for the low-risk category.
- Debt consolidation represents the largest loan purpose by application volume.
- Monthly loan application volume increased from approximately 2.3K in January to 4.3K in December in the dashboard.

These are descriptive findings from the sample dataset, not causal conclusions or a predictive credit scoring model.

## Project structure

```text
Banking_Portfolio/
├── 01_Dataset/          # Original CSV (local only unless sharing is authorized)
├── 02_SQL/
│   ├── 01_Data_Cleaning.sql
│   ├── 02_Banking_Analysis.sql
│   └── 03_SQL_Views.sql
├── 03_PowerBI/          # Power BI report (.pbix)
├── 04_Screenshots/      # Four dashboard screenshots
└── README.md
```

## Reproduce locally

1. Install SQL Server (Express is sufficient), SSMS, and Power BI Desktop.
2. Create a database named `Banking_Portfolio` and import the original CSV as `dbo.bank_loan_raw`. Preserve the correct source date locale, allow nulls in the staging table, and use numeric types with sufficient range and precision.
3. Execute the three SQL scripts in numerical order. The first script assumes the staging table has already been imported and does not automatically rebuild an existing cleaned table.
4. Open the Power BI report, update the SQL Server data source to your local instance (originally `.\SQLEXPRESS`) and database, then authenticate and refresh. The report uses `dbo.vw_bank_loan_portfolio`.
5. Verify executive KPIs and monthly totals against the original dataset; test each RLS role separately.

The consolidated SQL scripts are packaged for reproducibility; the revised versions have not been independently executed against a fresh database. The original CSV's redistribution rights and a full source-to-target date audit have not been independently verified. Share the dataset or imported PBIX publicly only when authorized; an imported PBIX can contain underlying borrower-level data.

## Dashboard Previews

### 1. Executive Overview
![Executive Overview](04_Screenshots/1_Executive_Overview.png)

### 2. Credit Risk Analysis
![Credit Risk Analysis](04_Screenshots/02_Credit_Risk_Analysis.png)

### 3. Financial Performance
![Financial Performance](04_Screenshots/03_Financial_Performance.png)

### 4. Customer Analytics
![Customer Analytics](04_Screenshots/04_Customer_Analytics.png)


## Author

Sravan Tej Reddy Kondeti | [GitHub](https://github.com/Sravan-kondeti)
