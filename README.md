# 🏦 Bank Loan Analysis Dashboard | Power BI

An interactive Bank Loan Analysis Dashboard built using Microsoft Power BI and SQL to analyze loan applications, funded amounts, repayments, borrower profiles, and loan performance. The project provides meaningful insights into lending activities, borrower behavior, and overall loan quality to support data-driven financial decisions.

## 1. Project Title / Headline

**🏦 Bank Loan Analysis: Financial Lending & Risk Insights Dashboard**

A dynamic, interactive Power BI dashboard designed to analyze bank loan data, monitor lending performance, evaluate good and bad loans, and identify trends across loan applications, repayments, borrower demographics, and financial metrics.

## 2. Short Description / Purpose

The Bank Loan Analysis Dashboard is an interactive business intelligence solution developed to monitor and analyze bank lending operations.

The dashboard focuses on important financial KPIs such as Total Loan Applications, Total Funded Amount, Total Amount Received, Average Interest Rate, and Average Debt-to-Income (DTI) Ratio.

It helps financial analysts and banking professionals understand loan distribution, evaluate loan performance, identify potential lending risks, and make informed business decisions.

## 3. Tech Stack

The project was developed using the following tools and technologies:

- 📊 **Microsoft Power BI Desktop** – Used to develop interactive dashboards and visualize key financial metrics.
- 🗄️ **Microsoft SQL Server** – Used for data querying, aggregation, KPI calculations, and business analysis.
- 🔄 **Power Query** – Used for data transformation and preparation.
- 🧮 **DAX (Data Analysis Expressions)** – Used to create calculated measures and business KPIs.
- 📈 **Data Visualization** – Used to present loan trends, borrower information, and financial performance.
- 📁 **File Formats** – `.sql` for SQL queries, `.pbix` for Power BI reports, and `.png` for dashboard screenshots.

## 4. Data Source

**Dataset:** Bank Loan Dataset

The project uses a bank loan dataset containing loan application records and borrower-related information.

The dataset includes the following key attributes:

- `id` – Unique loan application identifier.
- `issue_date` – Date when the loan was issued.
- `loan_amount` – Amount of loan funded.
- `total_payment` – Total amount received from borrowers.
- `loan_status` – Current status of the loan.
- `int_rate` – Interest rate charged on the loan.
- `dti` – Debt-to-Income ratio.
- `address_state` – Borrower's state.
- `term` – Loan repayment duration.
- `emp_length` – Borrower's employment length.
- `purpose` – Purpose of the loan.
- `home_ownership` – Borrower's home ownership category.

The dataset was analyzed to identify lending patterns, repayment performance, and borrower characteristics.

## 5. Features / Highlights

### • Business Problem

Banks handle a large number of loan applications and need to monitor lending performance, repayment activities, and credit risk.

However, analyzing raw loan records makes it difficult to quickly identify:

- How many loan applications are received?
- How much money has been funded?
- How much money has been received from borrowers?
- What percentage of loans are good or bad?
- Which states and loan purposes receive the highest funding?
- How do interest rates and DTI ratios vary across loan statuses?

### • Goal of the Dashboard

To develop an interactive dashboard that:

- Monitors overall bank lending performance.
- Tracks loan applications and funded amounts.
- Analyzes good loan and bad loan performance.
- Compares current-month and previous-month KPIs.
- Identifies monthly lending trends.
- Analyzes borrower profiles and loan distribution.
- Supports data-driven lending and risk assessment decisions.

### • Walkthrough of Key KPIs and Visuals

**1. Key Performance Indicators (KPIs)**

The dashboard tracks the following important metrics:

- Total Loan Applications
- MTD (Month-to-Date) Loan Applications
- PMTD (Previous Month-to-Date) Loan Applications
- Total Funded Amount
- Total Amount Received
- Average Interest Rate
- Average DTI Ratio
- Good Loan Percentage
- Bad Loan Percentage

**2. Good Loan vs. Bad Loan Analysis**

Analyzes loan performance based on loan status:

- Good Loans: Fully Paid and Current.
- Bad Loans: Charged Off.

Displays the number of applications, funded amount, amount received, and percentage contribution for both categories.

**3. Monthly Trend Analysis**

Analyzes loan applications, funded amounts, and total repayments across different months to identify lending trends and changes in financial performance.

**4. State-wise Analysis**

Provides a geographical comparison of loan applications, funded amounts, and total repayments across different states.

**5. Loan Term Analysis**

Examines loan distribution based on repayment duration, including 36-month and 60-month loan terms.

**6. Employee Length Analysis**

Analyzes loan applications and financial performance based on borrowers' employment experience.

**7. Loan Purpose Analysis**

Identifies the most common reasons for borrowing and compares loan applications, funded amounts, and repayments across different loan purposes.

**8. Home Ownership Analysis**

Examines loan distribution across home ownership categories to understand borrower profiles and lending patterns.

### • Business Impact & Insights

- **Loan Performance Monitoring:** Helps monitor loan applications, funding, and repayment activities.
- **Risk Assessment:** Provides visibility into good and bad loan distribution.
- **Regional Analysis:** Identifies states with higher lending activities.
- **Borrower Analysis:** Helps understand loan distribution based on employment and home ownership.
- **Trend Identification:** Highlights monthly changes in loan applications and funded amounts.
- **Business Decision Support:** Provides summarized financial information to support lending strategy and business planning.

## 6. Screenshots / Demos

The following screenshots showcase the interactive Bank Loan Analysis Dashboard developed using Power BI.

### Dashboard Summary
https://github.com/omkar658/Bank_Loan_Analysis/blob/main/Bank_Loan_Summary.png

### Dashboard Overview
https://github.com/omkar658/Bank_Loan_Analysis/blob/main/Bank_Loan_Overview.png

### Dashboard Details
https://github.com/omkar658/Bank_Loan_Analysis/blob/main/Bank_Loan_Details.png

