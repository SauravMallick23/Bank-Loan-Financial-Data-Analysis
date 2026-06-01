-- create database
CREATE DATABASE IF NOT EXISTS loan_dept_db;
-- use database
USE loan_dept_db;
-- table created and data imported. there are 38576 rows data available
SELECT * FROM loan_data;
-- data cleaning
ALTER TABLE loan_data
CHANGE COLUMN id loan_id INT;

ALTER TABLE loan_data 
MODIFY COLUMN issue_date DATE,
MODIFY COLUMN last_credit_pull_date DATE,
MODIFY COLUMN last_payment_date DATE,
MODIFY COLUMN next_payment_date DATE;

-- Basic data extraction
-- 01. Total Loan Applications
SELECT COUNT(loan_id) AS total_loan_application FROM loan_data;

-- 02. Total loan application in the month of march.
SELECT COUNT(loan_id) AS loan_application FROM loan_data
WHERE MONTH(issue_date) = 3; -- for month March

-- 03. Total Funded Amount
SELECT SUM(loan_amount) AS total_fund FROM loan_data;

-- 04. Total Amount Received
SELECT SUM(total_payment) AS total_amount_collect FROM loan_data;

-- 04. Average Interest Rate
SELECT ROUND(AVG(int_rate) * 100,2) AS avg_int_rate FROM loan_data;

-- 05. Avg Debt to Income ratio.
SELECT ROUND(AVG(dti)*100,2) AS avg_dti FROM loan_data;

-- 06. Good Loan Applications
SELECT COUNT(loan_id) AS loan_application FROM loan_data
WHERE loan_status = 'fully paid' OR loan_status = 'current';
-- 07. Bad Loan Applications
SELECT COUNT(loan_id) AS loan_application FROM loan_data
WHERE loan_status = 'charged off';

-- 08. Loan status
SELECT loan_status,
COUNT(loan_id) AS loan_application,
SUM(total_payment) AS total_amount_received,
SUM(loan_amount) AS total_invest_amount,
ROUND(AVG(int_rate)*100,2) AS avg_int_rate,
ROUND(AVG(dti)*100,2) AS avg_dti,
SUM(total_payment) - SUM(loan_amount) AS total_profit_loss
FROM loan_data
GROUP BY loan_status
ORDER BY loan_application DESC;

-- 	BANK LOAN REPORT 
	-- month-wise (month number, month name, total application, total amount received, total invest, total profit/loss)
SELECT 
MONTH(issue_date) AS month_number,
MONTHNAME(issue_date) AS month_name,
COUNT(loan_id) AS total_application,
SUM(total_payment) AS total_amount_received,
SUM(loan_amount) AS total_invest,
SUM(total_payment) - SUM(loan_amount) AS total_profit_loss
FROM loan_data
GROUP BY month_number,month_name
ORDER BY month_number;

	-- State-wise
SELECT address_state,
COUNT(loan_id) AS total_application,
SUM(total_payment) AS total_amount_received,
SUM(loan_amount) AS total_amount_invest
FROM loan_data
GROUP BY address_state
ORDER BY total_application;

	-- term-wise
SELECT 
	term,
    COUNT(loan_id) AS total_application,
    SUM(loan_amount) AS total_invest,
    SUM(total_payment) AS total_amount_received
    FROM
    loan_data
GROUP BY term
ORDER BY total_application;

	-- employee lenth
    SELECT emp_length,
     COUNT(loan_id) AS total_application,
    SUM(loan_amount) AS total_invest,
    SUM(total_payment) AS total_amount_received
    FROM
    loan_data
GROUP BY emp_length
ORDER BY emp_length;
    
    -- Home ownership
    SELECT home_ownership,
	COUNT(loan_id) AS total_application,
    SUM(loan_amount) AS total_invest,
    SUM(total_payment) AS total_amount_received
    FROM
    loan_data
GROUP BY home_ownership
ORDER BY total_application;
    -- Purpose
SELECT purpose,
COUNT(loan_id) AS total_application,
SUM(total_payment) AS total_amount_received,
SUM(loan_amount) AS total_amount_invest
FROM loan_data
GROUP BY purpose
ORDER BY total_application;












