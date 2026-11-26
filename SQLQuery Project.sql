select*
from dbo.[Loan Approval Project]


select count(loan_status) As Total_Loans_percent
from dbo.[Loan Approval Project] 
Where loan_status = ' Approved'

SELECT CAST(100.0 * AVG(CASE WHEN loan_status = 'Approved' THEN 1.0 ELSE 0 END) AS DECIMAL(5,2)) AS approval_rate
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')

SELECT
    loan_intent,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END) AS approved_loans,
    CAST(100.0 * SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END)
         / NULLIF(COUNT(*), 0) AS DECIMAL(5,2)) AS approval_rate
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY loan_intent
ORDER BY approval_rate DESC;

SELECT
    [Credit_Score_band] AS credit_score_band,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END) AS approved_loans,
    CAST(100.0 * SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END)
         / NULLIF(COUNT(*), 0) AS DECIMAL(5,2)) AS approval_rate,
    CAST(AVG(TRY_CAST(REPLACE(Loan_Intrest_Rate, '%', '') AS DECIMAL(6,2))) AS DECIMAL(5,2)) AS avg_interest_rate
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY [Credit_Score_band]
ORDER BY MIN(credit_score)

SELECT
    Home_Ownership,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END) AS approved_loans,
    CAST(100.0 * SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END)
         / NULLIF(COUNT(*), 0) AS DECIMAL(5,2)) AS approval_rate
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY Home_Ownership
ORDER BY approval_rate DESC
SELECT
    previous_loan_defaults_on_file,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END) AS approved_loans,
    CAST(100.0 * SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END)
         / NULLIF(COUNT(*), 0) AS DECIMAL(5,2)) AS approval_rate
FROM [Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY previous_loan_defaults_on_file
ORDER BY approval_rate DESC
SELECT
    [Educatio_Level] AS education_level,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_amnt AS DECIMAL(12,2))) AS DECIMAL(10,2)) AS avg_loan_amount,
    CAST(AVG(TRY_CAST(REPLACE(Loan_Intrest_Rate, '%', '') AS DECIMAL(6,2))) AS DECIMAL(5,2)) AS avg_interest_rate
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY Educatio_Level
ORDER BY avg_loan_amount DESC

SELECT
    Income_Band,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_amnt AS DECIMAL(12,2))) AS DECIMAL(10,2)) AS avg_loan_amount,
    CAST(100.0 * AVG(CAST(loan_percent_income AS DECIMAL(8,4))) AS DECIMAL(5,2)) AS avg_loan_pct_of_income
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY Income_Band
ORDER BY avg_loan_pct_of_income DESC

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(CAST(loan_amnt AS DECIMAL(18,2))) AS total_loan_value,
    CAST(100.0 * SUM(CAST(loan_amnt AS DECIMAL(18,2)))
         / SUM(SUM(CAST(loan_amnt AS DECIMAL(18,2)))) OVER () AS DECIMAL(5,2)) AS percent_of_total_value,
    CAST(AVG(CAST(loan_amnt AS DECIMAL(18,2))) AS DECIMAL(10,2)) AS avg_loan_amount
FROM dbo.[Loan Approval Project]
WHERE loan_status IN ('Approved', 'Not Approved')
GROUP BY loan_status
ORDER BY total_loan_value DESC
