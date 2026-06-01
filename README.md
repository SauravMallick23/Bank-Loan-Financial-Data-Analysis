# Bank Loan Financial Data Analysis (SQL & Analytics)

## Project Overview
This repository contains a comprehensive data analytics project focused on evaluating financial loan risk, applicant behavior, and overall lending profitability. Utilizing a dataset of 38,576 bank loan records (`financial_loan.csv`), I designed and executed a robust MySQL database structure to extract critical performance metrics, monitor "Good" vs. "Bad" loans, and break down banking operations by state, loan purpose, and employment tenure.

## Key Performance Indicators (KPIs) Discovered
Through structured database queries, the following macro-financial insights were uncovered:
* **Total Loan Applications:** 38,576 total records processed.
* **Total Funded Amount:** Total capital deployed to borrowers.
* **Total Amount Collected:** $47,307,093 successfully recovered (Refer to `total amount received.png` & `financial_loan.csv`).
* **Average Interest Rate:** 12.05% across the entire portfolio (Refer to `avg int rate.png`).
* **Average Debt-to-Income (DTI) Ratio:** 13.33% (Refer to `avg dti.png`).

## Portfolio Health: Good Loans vs. Bad Loans
A distinct segmentation analysis was conducted to monitor bank risk profile metrics:
* **Good Loans (Fully Paid & Current):** Dominated the portfolio with **33,243 applications**, showcasing strong borrower credibility, recovering substantial profits (`status.png`).
* **Bad Loans (Charged Off):** Accounted for **5,333 applications**, introducing a net loss of -$28,247,462 that emphasizes the need for optimized risk mitigation policies (`status.png`).

## Deep-Dive Analysis Sections
The project scales down from macro metrics into granular operational viewpoints (Refer to `report.png` for consolidated outputs):
1. **Monthly Trends:** Tracked application influx showing a noticeable climb toward the end of the year, finishing strong with December peaking at 4,314 applications.
2. **Regional Metrics:** State-by-state assessment (`state.png`) identifying primary geographic markets and volume distributions.
3. **Loan Purpose Breakdown:** Evaluated what drives borrower demand (`purpose.png`), revealing **Debt Consolidation** as the clear primary driver with 18,214 applications.

## Tech Stack Used
* **Database Management System:** MySQL / SQL Server
* **Data Processing & Schema Management:** DDL & DML Scripting, Date Manipulation Functions (`MONTH()`, `MONTHNAME()`), Aggregations (`SUM`, `AVG`, `COUNT`), and Data Segmentation (`GROUP BY`, `ORDER BY`).
