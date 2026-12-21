-- =========================================================
-- TELECOM CUSTOMER CHURN ANALYSIS
-- BUSINESS QUESTIONS ANALYSIS
-- =========================================================
-- Dataset: Customer_Table
-- Platform: Google BigQuery
-- Project: Telecom Customer Churn Analysis


-- =========================================================
-- QUESTION 1
-- HOW MANY CUSTOMERS JOINED THE COMPANY DURING
-- THE LAST QUARTER?
-- =========================================================


============================================================
--  TOTAL NUMBER OF CUSTOMERS WHO JOINED
===========================================================
SELECT
      COUNT(`Customer ID`) AS `Total Joined Customers`
FROM
      `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
      `Customer Status` = 'Joined'




-- =========================================================
-- QUESTION 2
-- WHAT IS THE CUSTOMER PROFILE FOR CUSTOMERS WHO
-- CHURNED, JOINED, AND STAYED? ARE THEY DIFFERENT?
-- =========================================================

============================================================
--2.1  CUSTOMER PROFILE COMPARISON BY AGE GROUP
===========================================================
WITH Age_Segment_Analysis AS (
SELECT
       CASE
           WHEN Age BETWEEN 18 AND 29 THEN '18-29'
           WHEN Age BETWEEN 30 AND 44 THEN '30-44'
           WHEN Age BETWEEN 45 AND 60 THEN '45-60'
           WHEN Age >= 61 THEN '61+'
       END AS `Age Group`,
       `Customer Status`,
        COUNT(`Customer ID`) AS `Total Customers`
FROM
       `reinhardproject.TELECOM_DATASET.Customer_Table`
GROUP BY
       `Age Group`,
       `Customer Status`
)
       SELECT
             `Age Group`,
             `Customer Status`,
             `Total Customers`,
             ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Age Group`)
             * 100), 2) AS `Customer Status Share`
       FROM
             Age_Segment_Analysis


=========================================================
--2.2   CUSTOMER PROFILE ANALYSIS BY GENDER
=========================================================
WITH Gender_Status_Analysis AS (
    SELECT
        Gender,
        `Customer Status`,
        COUNT(`Customer ID`) AS `Total Customers`
    FROM
        `reinhardproject.TELECOM_DATASET.Customer_Table`
    GROUP BY
        Gender,
        `Customer Status`
)
SELECT
    Gender,
    `Customer Status`,
    `Total Customers`,
    ROUND(
        (`Total Customers` /
        SUM(`Total Customers`) OVER (PARTITION BY Gender)) * 100,
        2
    ) AS `Customer Status Share within Gender`
FROM
    Gender_Status_Analysis;


============================================================
--2.3   CUSTOMER PROFILE ANALYSIS BY MARITAL STATUS
============================================================
WITH Marital_Status_Analysis AS (
SELECT
      CASE
          WHEN Married = true THEN 'Married'
          ELSE 'Not Married'
       End AS `Marital Status`,
       `Customer Status`,
       COUNT(`Customer ID`) AS `Total Customers`
FROM
       `reinhardproject.TELECOM_DATASET.Customer_Table`
GROUP BY
      `Marital Status`,
      `Customer Status`
)
      SELECT
            `Marital Status`,
            `Customer Status`,
            `Total Customers`,
            ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Marital Status`))
             * 100, 2) AS `Customer Status Distribution %`   
       FROM
             Marital_Status_Analysis


==============================================================
--2.4   CUSTOMER PROFILE ANALYSIS BY DEPENDENT STATUS
==============================================================  
WITH Dependent_Analysis AS (
SELECT
      CASE
          WHEN `Number of Dependents` = 0 THEN 'No Dependent'
          WHEN `Number of Dependents` > 0 THEN 'Has Dependent'
     END AS `Dependent Status`,
     `Customer Status`,
     COUNT(`Customer ID`) AS `Total Customers`

     
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
GROUP BY
     `Dependent Status`,
     `Customer Status`
)
      SELECT
            `Dependent Status`,
            `Customer Status`,
            `Total Customers`,
            ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Dependent Status`))
             * 100, 2) AS `Customer status Distribution %`
      FROM
            Dependent_Analysis        





-- =========================================================
-- QUESTION 3
-- WHAT SEEM TO BE THE KEY DRIVERS OF CUSTOMER CHURN?
-- =========================================================

============================================================
-- 3.1 CHURN ANALYSIS BY CONTRACT TYPE
============================================================
WITH Contract_Analysis AS (
SELECT
     Contract,
     `Customer Status`,
     COUNT(`Customer ID`) AS `Total Customers`
FROM
    `reinhardproject.TELECOM_DATASET.Customer_Table`

WHERE
      `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
       Contract,
       `Customer Status`
)
     SELECT
           Contract,
           `Customer Status`, 
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY Contract))
           * 100, 2) AS `Customer Status by Contract %`
     FROM
           Contract_Analysis


============================================================
--3.2 CHURN ANALYSIS BY TENURE GROUP
============================================================
WITH Tenure_Count AS (
SELECT
     CASE
         WHEN `Tenure in Months` BETWEEN 1 AND 6 THEN '1-6'
         WHEN `Tenure in Months` BETWEEN 7 AND 12 THEN '7-12'
         WHEN `Tenure in Months` BETWEEN 13 AND 24 THEN '13-24'
         WHEN `Tenure in Months` BETWEEN 25 AND 48 THEN '25-48'
         WHEN `Tenure in Months` BETWEEN 49 AND 72 THEN '49-72'
     END AS `Tenure Segment`,
     `Customer Status`,
     COUNT(`Customer ID`) AS `Total Customers`
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
      `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
      `Tenure Segment`,
      `Customer Status`
)
    SELECT
          `Tenure Segment`,
          `Customer Status`,
          `Total Customers`,
          ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Tenure Segment`))
          * 100, 2) AS `Churn Rate by Tenure Segment`
    FROM
         Tenure_Count


============================================================
--3.3 CHURN ANALYSIS BY PAYMENT METHOD
============================================================
WITH Payment_Total AS (
SELECT
     `Payment Method`,
     `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
      `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
      `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
      `Payment Method`,
      `Customer Status`
)
    SELECT
         `Payment Method`,
         `Customer Status`,
         `Total Customers`,
         ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Payment Method`))
         * 100, 2) AS `Customer status share within Payment Method %`
    FROM
         Payment_Total


============================================================
--3.4 CHURN ANALYSIS BY INTERNET TYPE
============================================================
WITH Internet_Type_Analysis AS (
SELECT
      CASE
          WHEN `Internet Type` IS NULL THEN 'No Internet'
          ELSE `Internet Type`
      END AS `Internet Type`,
      `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
      `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer status` IN ('Churned', 'Stayed')
GROUP BY
      `Internet Type`,
      `Customer Status`
)
     SELECT
          `Internet Type`,
          `Customer Status`,
          `Total Customers`,
          ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Internet Type`))
          * 100, 2) AS `Customer Status Share within Internet Type %`
     FROM
          Internet_Type_Analysis


=============================================================
--3.5 CHURN ANALYSIS BY CUSTOMER VALUE SEGMENT
=============================================================
WITH Customer_Revenue_Analysis AS (
SELECT
      CASE
          WHEN `Total Revenue` <= 1010.53 THEN 'Low Value'
          WHEN `Total Revenue` > 1010.53 AND `Total Revenue` <= 3735.75 THEN 'Medium Value'
          WHEN `Total Revenue` > 3735.75 THEN 'High Value'
      END AS `Customer Value Segmentation`,
      `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
     `Customer Value Segmentation`,
     `Customer Status`
)
     SELECT
           `Customer Value Segmentation`,
           `Customer Status`,
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Customer Value Segmentation`))
           * 100, 2) AS `Customer Status share within Value Segment %`
     FROM
            Customer_Revenue_Analysis


============================================================
--3.6 CHURN ANALYSIS BY MONTHLY CHARGE GROUP
============================================================
WITH Monthly_Charge_Analysis AS (
SELECT
      CASE
          WHEN `Monthly charge Clean` IS NULL THEN 'Unknown Charge'
          WHEN `Monthly charge Clean` <= 35.5 THEN 'Lower Charge'
          WHEN `Monthly charge Clean` <= 89.9 THEN 'Medium Charge'
          WHEN `Monthly charge Clean` > 89.9 THEN 'Higher Charge'
      END AS `Monthly Charge Group`,
      `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
      `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
      `Monthly Charge Group`,
      `Customer Status`
)
     SELECT
           `Monthly Charge Group`,
           `Customer Status`,
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Monthly Charge Group`))
           * 100, 2) AS `Customer Share Status within Monthly charge Group %`
      FROM
            Monthly_Charge_Analysis
      



-- =========================================================
-- QUESTION 4
-- IS THE COMPANY LOSING HIGH-VALUE CUSTOMERS?
-- IF SO, HOW CAN THEY RETAIN THEM?
-- =========================================================

============================================================
-- 4.1 HIGH-VALUE CHURN ANALYSIS BY CONTRACT TYPE 
============================================================
WITH High_Value_Analysis AS (
SELECT
      CASE
          WHEN `Total Revenue` <= 1010.53 THEN 'Low Value'
          WHEN `Total Revenue` > 1010.53 AND `Total Revenue` <= 3735.75 THEN 'Medium Value'
          WHEN `Total Revenue` > 3735.75 THEN 'High Value'
      END AS `Customer Value Segmentation`,
       Contract,
      `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
     `Customer Value Segmentation`,
      Contract,
     `Customer Status`
)
     SELECT
           `Customer Value Segmentation`,
            Contract,
           `Customer Status`,
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY Contract))
           * 100, 2) AS `Customer Status share within Contract type %`
     FROM
            High_Value_Analysis
     WHERE
           `Customer Value Segmentation` = 'High Value'



-- ==================================================================
-- 4.2 HIGH-VALUE CHURN ANALYSIS BY INTERNET TYPE AND ONLINE SECURITY
-- ==================================================================
WITH High_Value_Analysis AS (
SELECT
      CASE
          WHEN `Total Revenue` <= 1010.53 THEN 'Low Value'
          WHEN `Total Revenue` > 1010.53 AND `Total Revenue` <= 3735.75 THEN 'Medium Value'
          WHEN `Total Revenue` > 3735.75 THEN 'High Value'
      END AS `Customer Value Segmentation`,
      CASE 
          WHEN `Internet Service` = false THEN 'No Internet'
          WHEN `Internet Service` = true
             AND  `Online Security` = false THEN 'Internet Only'
          WHEN `Internet Service` = true
             AND `Online Security` = true THEN 'Internet + Online Security'
      END AS `Online Security Group`,
      `Customer Status`,
      COUNT(`Customer ID`) AS `Total Customers`
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
     `Customer Value Segmentation`,
     `Online Security Group`,
     `Customer Status`
)
     SELECT
           `Customer Value Segmentation`,
           `Online Security Group`,
           `Customer Status`,
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Online Security Group`))
           * 100, 2) AS `Customer Status share within Online Security Group %`
     FROM
            High_Value_Analysis
     WHERE
           `Customer Value Segmentation` = 'High Value'


========================================================================
--4.3 HIGH-VALUE CHURN ANALYSIS BY INTERNET TYPE AND TECH SUPPORT
========================================================================
WITH High_Value_Analysis AS (
SELECT
      CASE
          WHEN `Total Revenue` <= 1010.53 THEN 'Low Value'
          WHEN `Total Revenue` > 1010.53 AND `Total Revenue` <= 3735.75 THEN 'Medium Value'
          WHEN `Total Revenue` > 3735.75 THEN 'High Value'
      END AS `Customer Value Segmentation`,
      CASE 
          WHEN `Internet Service` = false THEN 'No Internet'
          WHEN `Internet Service` = true   
             AND `Premium Tech Support` = false THEN 'Internet Only'
          WHEN `Internet Service` = true   
             AND `Premium Tech Support` = true THEN 'Internet + Tech Support'
      END AS `Tech Support Group`,
      `Customer Status`,
       COUNT(`Customer ID`) AS `Total Customers`
FROM
     `reinhardproject.TELECOM_DATASET.Customer_Table`
WHERE
     `Customer Status` IN ('Churned', 'Stayed')
GROUP BY
     `Customer Value Segmentation`,
     `Tech Support Group`,
     `Customer Status`
)
     SELECT
           `Customer Value Segmentation`,
           `Tech Support Group`,
           `Customer Status`,
           `Total Customers`,
           ROUND((`Total Customers` / SUM(`Total Customers`) OVER (PARTITION BY `Tech Support Group`))
           * 100, 2) AS `Customer Status share within Tech Support Group %`
     FROM
            High_Value_Analysis
     WHERE
           `Customer Value Segmentation` = 'High Value'