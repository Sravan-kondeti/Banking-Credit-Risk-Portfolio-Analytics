-- PROJECT: Banking Portfolio Analytics
-- STEP 3: SQL View for Power BI
-- Prerequisite: cleaned table created by 01_Data_Cleaning.sql.
USE Banking_Portfolio;
GO

-- Preserve the existing Power BI source name and schema.
CREATE OR ALTER VIEW dbo.vw_bank_loan_portfolio AS
SELECT *
FROM dbo.bank_loan_clean;
GO

-- Validate view row count (expected: 38,576 for the project dataset).
SELECT COUNT(*) AS Total_Records
FROM dbo.vw_bank_loan_portfolio;
