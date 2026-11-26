Loan Approval and Risk Analysis

This is my Power BI project on 45,000 loan applications. I wanted to find out who gets approved, how the loans are priced, and whether the decisions follow how risky the applicant is.

Question I set out to answer

What affects whether a loan gets approved, and do approval and interest rate match the applicant's risk?

Main numbers

Metric	Value
Total applications	45,000
Approval rate	22.22%
Total loan value	$431.24M
Average interest rate	11.01%
Average credit score	633

What I found

	1.	Anyone with a previous default on file was rejected. None of the 22,858 applicants with a default was approved, while 45.2% of the others were.
	2.	Credit score made almost no difference. Approval stayed between 21.6% and 22.5% across the credit bands, and the average interest rate stayed around 11%.
	3.	Renters were approved most often (32.4%), compared with 7.5% for homeowners. By loan purpose, debt consolidation was highest at 30.3% and venture was lowest at 14.4%.
	4.	Approval went up as the loan became a bigger share of income, from 11.8% for loans under 10% of income to 75.4% for loans over 40%.
	5.	The low income band borrowed the most compared with income, about 15.2% on average.
	6.	Rejected applications made up 74.8% of the total loan value ($322.69M out of $431.24M).
	7.	Education level and gender made almost no difference to approval, loan size or interest rate.

Files in this repository

File	What it is
Loan_data_project.pbix	The Power BI dashboard with 5 KPI cards, 5 charts and 4 slicers
dashboard.png	A screenshot of the dashboard
loan_approval_cleaned.csv	The cleaned data, 45,000 applications and 17 columns

What is on the dashboard

	•	KPI cards: Total Applications, Approval Rate, Total Loan Value, Average Interest Rate and Average Credit Score
	•	Charts: approval rate by loan intent, approval rate by credit score band, applications by home ownership, total loan amount by income band, and interest rate against credit score
	•	Slicers: Gender, Home Ownership, Loan Intent and Education Level

How I prepared the data

	•	Removed the blank rows, which left 45,000 applications. There were no duplicates or missing values.
	•	Changed income and interest rate from text to numbers.
	•	Changed loan status to Approved and Not Approved and made the text in the category columns consistent.
	•	Added Age Group, Income Band and Credit Score Band columns. The credit bands are Poor (under 580), Fair (580 to 669), Good (670 to 739), Very Good (740 to 799) and Excellent (800 and above).
	•	Wrote DAX measures for the KPI cards and answered eight business questions about approval rate, interest rate, loan amount and loan value.

Limitations

	•	There are no dates in the data, so I could not look at trends over time.
	•	The results show patterns, not causes.
	•	Some groups are very small, such as the Excellent credit band (3 applicants) and the High income band (104 applicants).
	•	Approved applicants borrowed more, paid higher rates and earned less than rejected ones. That is unusual, so the loan status column should be checked before using these results to make decisions.

Opening the dashboard

Download Loan_data_project.pbix and open it in Power BI Desktop, which is free on Windows.

Tools used

Power BI, DAX, SQL and Excel

Data source

Loan data set from GitHub

Author

Kennedy Oletu, Data Analytics Capstone Project
