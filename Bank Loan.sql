select*from Bank_loan;

-- How many total loan applications were received by the bank
select count(id) as Total_Loan_application FROM Bank_loan;

-- How many loan applications were received in December 2021 (MTD)
select count(id) as MTD_Loan_Applications  FROM Bank_loan
where MONTH(issue_date)= 12 AND YEAR(issue_date) = 2021;

-- How many loan applications were received in November 2021 (PMTD)
select count(id) as PMTD_Loan_Applications  FROM Bank_loan
 where MONTH(issue_date)= 11 AND YEAR(issue_date) = 2021;

-- What was the total funded loan amount in December 2021
select SUM(loan_amount) as MTD_Total_Funded_Amount from Bank_loan
where MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

-- What was the total funded loan amount in November 2021
select SUM(loan_amount) as PMTD_Total_Funded_Amount from Bank_loan
where MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

-- What was the total amount received in December
select sum(total_payment) as MTD_Total_Amount_Received from Bank_loan
where MONTH(issue_date) = 12;

-- What was the total amount received in November
select sum(total_payment) as PMTD_Total_Amount_Received from Bank_loan
where MONTH(issue_date) = 11;

-- What was the average interest rate in December
select round(AVG(int_rate),4) * 100 as MTD_Avg_Interest_Rate from Bank_loan
where month(issue_date) = 12;

-- What was the average interest rate in November
select round(AVG(int_rate),4) * 100 as PMTD_Avg_Interest_Rate from Bank_loan
where month(issue_date) = 11;

-- What was the average DTI in December
select round(avg(dti),4) * 100 as MTD_Avg_DTI from Bank_loan
where month(issue_date) = 12;

-- What was the average DTI in November
select round(avg(dti),4) * 100 as PMTD_Avg_DTI from Bank_loan
where month(issue_date) = 11;

-- What is the percentage of good loans
select
	  (count(case when loan_status = 'Fully Paid' OR loan_status = 'Current' then id  end) * 100)
	  /
	  count(id) as Good_Loan_Percentage from bank_loan;

-- How many good loan applications were received
select count(id) as Good_Loan_Application from Bank_loan
where loan_status = 'Fully Paid' OR loan_status = 'Current';

-- What is the total funded amount for good loans
select sum(loan_amount) as Good_Loan_Funded_Amount from Bank_loan
where loan_status = 'Fully Paid' OR loan_status = 'Current'

-- What is the total amount received from good loans
select sum(total_payment) as Good_Loan_Amount_Received from Bank_loan
where loan_status = 'Fully Paid' OR loan_status = 'Current'

-- What is the percentage of bad loans
SELECT
    (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / 
	COUNT(id) AS Bad_Loan_Percentage
FROM Bank_loan;

-- How many bad loan applications were received
SELECT COUNT(id) AS Bad_Loan_Applications FROM Bank_loan
WHERE loan_status = 'Charged Off';

-- What is the total funded amount for bad loans
SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount FROM Bank_loan
WHERE loan_status = 'Charged Off';

-- What is the total amount received from bad loans
SELECT SUM(total_payment) AS Bad_Loan_amount_received FROM Bank_loan
WHERE loan_status = 'Charged Off';

-- How many loan applications are there for each loan status
SELECT
        loan_status,
        COUNT(id) AS LoanCount,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
    FROM
        Bank_loan
    GROUP BY
        loan_status;

-- What is the total amount received for each loan status
SELECT 
	loan_status, 
	SUM(total_payment) AS MTD_Total_Amount_Received, 
	SUM(loan_amount) AS MTD_Total_Funded_Amount 
FROM Bank_loan
WHERE MONTH(issue_date) = 12 
GROUP BY loan_status;

-- How many loan applications were received in each month, and what are the total funded amount and total amount received?
SELECT 
	MONTH(issue_date) AS Month_Number, 
	DATENAME(MONTH, issue_date) AS Month_name, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date)

-- How many loan applications were received from each state, and what are the total funded amount and total amount received
SELECT 
	address_state AS State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY address_state
ORDER BY address_state

-- How many loan applications were received for each loan term, and what are the total funded amount and total amount received
SELECT 
	term AS Term, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY Term
ORDER BY Term

-- How many loan applications were received for each employee length, and what are the total funded amount and total amount received
SELECT 
	emp_length AS Employee_Length, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY emp_length
ORDER BY emp_length

-- How many loan applications were received for each loan purpose, and what are the total funded amount and total amount received
SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY purpose
ORDER BY purpose

-- How many loan applications were received for each home ownership category, and what are the total funded amount and total amount received
SELECT 
	home_ownership AS Home_Ownership, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan
GROUP BY home_ownership
ORDER BY  home_ownership

