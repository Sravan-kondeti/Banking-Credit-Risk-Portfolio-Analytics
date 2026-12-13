-- PROJECT: Banking Portfolio Analytics
-- STEP 2: Banking Analysis
-- Prerequisite: 01_Data_Cleaning.sql and imported raw data.
USE Banking_Portfolio;
GO

-- 1. Executive KPIs (interest rate and DTI stored as fractions)
SELECT COUNT(*) AS Total_Loan_Applications,
       SUM(CAST(loan_amount AS decimal(19,2))) AS Total_Funded_Amount,
       SUM(CAST(total_payment AS decimal(19,2))) AS Total_Amount_Received,
       ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate,
       ROUND(AVG(dti) * 100, 2) AS Avg_DTI
FROM dbo.bank_loan_clean;

-- 2. Loan status analysis
SELECT loan_status,
       COUNT(*) AS Total_Applications,
       SUM(CAST(loan_amount AS decimal(19,2))) AS Funded_Amount,
       SUM(CAST(total_payment AS decimal(19,2))) AS Amount_Received,
       ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate,
       ROUND(AVG(dti) * 100, 2) AS Avg_DTI
FROM dbo.bank_loan_clean
GROUP BY loan_status
ORDER BY Total_Applications DESC;

-- 3. Good vs bad loans; keep unexpected statuses separate
WITH Classified AS (
    SELECT *, CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
        ELSE 'Other / Unknown'
    END AS Loan_Category
    FROM dbo.bank_loan_clean
)
SELECT Loan_Category,
       COUNT(*) AS Total_Applications,
       ROUND(COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER(), 0), 2) AS Loan_Percentage,
       SUM(CAST(loan_amount AS decimal(19,2))) AS Funded_Amount,
       SUM(CAST(total_payment AS decimal(19,2))) AS Amount_Received
FROM Classified
GROUP BY Loan_Category;

-- 4. Monthly trends
SELECT YEAR(issue_date) AS Loan_Year,
       MONTH(issue_date) AS Month_Number,
       DATENAME(MONTH, issue_date) AS Loan_Month,
       COUNT(*) AS Total_Applications,
       SUM(CAST(loan_amount AS decimal(19,2))) AS Funded_Amount,
       SUM(CAST(total_payment AS decimal(19,2))) AS Amount_Received
FROM dbo.bank_loan_clean
GROUP BY YEAR(issue_date), MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY Loan_Year, Month_Number;

-- 5. Credit risk by loan grade
SELECT grade,
       COUNT(*) AS Total_Applications,
       SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS Bad_Loans,
       ROUND(SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Bad_Loan_Percentage,
       SUM(CAST(loan_amount AS decimal(19,2))) AS Funded_Amount,
       ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate
FROM dbo.bank_loan_clean
GROUP BY grade
ORDER BY grade;

-- 6. State counts for Power BI RLS and slicer validation
SELECT address_state, COUNT(*) AS Total_Applications
FROM dbo.bank_loan_clean
WHERE address_state IN ('IL', 'CA', 'TX')
GROUP BY address_state
ORDER BY address_state;
