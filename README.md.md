\# TELECOM CUSTOMER CHURN ANALYSIS



\## 1. Project Overview



This project analyses customer churn for a telecommunications company using customer demographic, service, contract and revenue information.



The aim was to understand customer behavior, identify patterns associated with customer churn, examine the revenue impact of losing high-value customers, and develop recommendations to improve customer retention.



The project follows an end-to-end data analytics workflow, covering data cleaning, transformation, SQL analysis, interactive data visualization and business reporting.



\## 2. Business Questions



The analysis was guided by four main business questions:



1\. How many customers joined the company?

2\. What are the profiles of customers who churned, joined and stayed? Are there differences between them?

3\. What are the key patterns associated with customer churn?

4\. Is the company losing high-value customers? If so, what strategies could help retain them?



\## 3. Dataset and Data Source



The project uses the Telecom Customer Churn dataset provided through Maven Analytics, based on the IBM Cognos sample dataset.



\*\*Dataset overview:\*\*



\- Total customer records: 7,043

\- Original fields: 39

\- Customer statuses: Churned, Joined and Stayed



The dataset contains information about customer demographics, contracts, tenure, internet services, payment methods, monthly charges and total revenue.



\## 4. Tools and Technologies



\- \*\*Microsoft Excel:\*\* Initial data inspection and preparation.

\- \*\*Power Query:\*\* Data cleaning, transformation and customer segmentation.

\- \*\*Google BigQuery (SQL):\*\* Data investigation, aggregation, segmentation and validation of analytical results.

\- \*\*Power BI:\*\* Data modelling, DAX calculations and interactive dashboard development.

\- \*\*Microsoft PowerPoint:\*\* Presentation of findings, business insights and strategic recommendations.



\## 5. Data Preparation and Methodology



The data preparation process included:



\- Checking customer IDs for missing values and duplicates.

\- Identifying invalid monthly charge values.

\- Creating age groups and demographic categories.

\- Grouping customers by tenure and monthly charge.

\- Creating customer value segments using total revenue.

\- Creating additional internet service, online security and technical support categories.

\- Reviewing data quality issues without inventing replacement values for invalid monthly charges.



\### Customer Value Segmentation



Total revenue was divided into three approximately equal groups using `APPROX\_QUANTILES()` in BigQuery.



The calculated thresholds were:



\- \*\*Low Value:\*\* Total Revenue ≤ 1,010.53

\- \*\*Medium Value:\*\* Total Revenue > 1,010.53 and ≤ 3,735.75

\- \*\*High Value:\*\* Total Revenue > 3,735.75



\### Monthly Charge Grouping



The 25th and 75th percentiles were used to establish monthly charge boundaries.



The calculated thresholds were:



\- \*\*Lower Charge:\*\* Monthly Charge ≤ 35.50

\- \*\*Medium Charge:\*\* Monthly Charge > 35.50 and ≤ 89.90

\- \*\*Higher Charge:\*\* Monthly Charge > 89.90



Invalid and missing monthly charge values were excluded from the percentile calculation.



\### SQL Analysis and Validation



Google BigQuery was used to investigate the business questions through SQL queries involving:



\- Common Table Expressions (CTEs).

\- Conditional grouping using CASE statements.

\- Aggregations and customer counts.

\- Window functions.

\- Percentage calculations.

\- Customer segmentation and comparisons.



SQL results were compared with corresponding Power BI analytical results to check consistency.



\## 6. Analysis and Key Findings



\### 6.1 Customer Overview



The dataset contained 7,043 customer records:



| Customer Status | Customers | Share |

|---|---:|---:|

| Churned | 1,869 | 26.54% |

| Joined | 454 | 6.45% |

| Stayed | 4,720 | 67.02% |



Most customers remained with the company, while 26.54% of customer records were classified as churned.



Among existing customers (Churned and Stayed), the churn rate

