-- Total Applicants
SELECT COUNT(*) AS total_applicants FROM loan_data;

-- Loan Approval Count
SELECT loan_status, COUNT(*) 
FROM loan_data
GROUP BY loan_status;

-- Average Income by Loan Status
SELECT loan_status, AVG(applicant_income) AS avg_income
FROM loan_data
GROUP BY loan_status;

-- High Income Applicants
SELECT * 
FROM loan_data
WHERE applicant_income > 50000;

-- Loan Approval Rate
SELECT 
    COUNT(CASE WHEN loan_status='Approved' THEN 1 END) * 100.0 / COUNT(*) 
    AS approval_rate
FROM loan_data;
