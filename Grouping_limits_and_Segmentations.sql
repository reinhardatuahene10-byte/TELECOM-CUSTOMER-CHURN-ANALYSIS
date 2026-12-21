-- ==================================================
-- CUSTOMER GROUPING LIMITS AND SEGMENTATION
-- ==================================================

======================================================
-- 1. CUSTOMER VALUE SEGMENTATION: REVENUE THRESHOLDS
======================================================
SELECT
    APPROX_QUANTILES(`Total Revenue`, 3)[OFFSET(1)] AS `Lower Threshold`,
    APPROX_QUANTILES(`Total Revenue`, 3)[OFFSET(2)] AS `Upper Threshold`
FROM
    `reinhardproject.TELECOM_DATASET.Customer_Table`


=========================================================
-- 2. MONTHLY CHARGE GROUPING: PERCENTILE THRESHOLDS
=========================================================
SELECT
    COUNT(`Monthly Charge`) AS Valid_Records,

    APPROX_QUANTILES(`Monthly Charge`, 100)[OFFSET(25)] AS P25,

    APPROX_QUANTILES(`Monthly Charge`, 100)[OFFSET(75)] AS P75

FROM
    `reinhardproject.TELECOM_DATASET.Customer_Table`

WHERE
    `Monthly Charge` IS NOT NULL
    AND `Monthly Charge` >= 0;