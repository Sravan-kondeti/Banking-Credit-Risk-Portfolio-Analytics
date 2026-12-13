-- PROJECT: Banking Portfolio Analytics
-- STEP 1: Data Cleaning and Validation

USE Banking_Portfolio;
GO

-- 1. Validate total records
SELECT COUNT(*) AS Total_Records
FROM dbo.bank_loan_raw;

-- 2. Check duplicate loan IDs
SELECT id, COUNT(*) AS Duplicate_Count
FROM dbo.bank_loan_raw
GROUP BY id
HAVING COUNT(*) > 1;

-- 3. Check missing values
SELECT
    COUNT(*) - COUNT(id) AS Missing_ID,
    COUNT(*) - COUNT(emp_title) AS Missing_Job_Title,
    COUNT(*) - COUNT(annual_income) AS Missing_Income,
    COUNT(*) - COUNT(loan_amount) AS Missing_Loan_Amount,
    COUNT(*) - COUNT(int_rate) AS Missing_Interest_Rate,
    COUNT(*) - COUNT(dti) AS Missing_DTI,
    COUNT(*) - COUNT(loan_status) AS Missing_Loan_Status
FROM dbo.bank_loan_raw;

-- 4. Create cleaned table if it does not exist
IF OBJECT_ID('dbo.bank_loan_clean', 'U') IS NULL
BEGIN
    SELECT *
    INTO dbo.bank_loan_clean
    FROM dbo.bank_loan_raw;
END;

-- 5. Handle missing job titles
UPDATE dbo.bank_loan_clean
SET emp_title = 'Unknown'
WHERE emp_title IS NULL
   OR LTRIM(RTRIM(emp_title)) = '';

-- 6. Validate cleaned data
SELECT
    COUNT(*) AS Total_Records,
    COUNT(CASE WHEN emp_title IS NULL
        THEN 1 END) AS Missing_Titles,
    COUNT(CASE WHEN emp_title = 'Unknown'
        THEN 1 END) AS Unknown_Titles
FROM dbo.bank_loan_clean;