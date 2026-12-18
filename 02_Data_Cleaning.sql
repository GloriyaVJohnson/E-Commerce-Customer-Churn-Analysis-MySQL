USE ecomm;

-- Create a backup of the original customer dataset

CREATE TABLE customer_churn_raw
LIKE customer_churn;

-- Copy all original customer records

INSERT INTO customer_churn_raw
SELECT *
FROM customer_churn;

SELECT
    (SELECT COUNT(*) FROM customer_churn) AS Main_Table_Count,
    (SELECT COUNT(*) FROM customer_churn_raw) AS Backup_Table_Count;
    
    USE ecomm;
-- Missing Value Analysis
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Tenure IS NULL) AS Missing_Tenure,
    SUM(WarehouseToHome IS NULL) AS Missing_WarehouseToHome,
    SUM(HourSpendOnApp IS NULL) AS Missing_HourSpendOnApp,
    SUM(OrderAmountHikeFromlastYear IS NULL) AS Missing_OrderAmountHike,
    SUM(DaySinceLastOrder IS NULL) AS Missing_DaySinceLastOrder,
    SUM(CouponUsed IS NULL) AS Missing_CouponUsed,
    SUM(OrderCount IS NULL) AS Missing_OrderCount
FROM customer_churn;

-- Missing Value Summary

SELECT 'Tenure' AS Column_Name,
       SUM(Tenure IS NULL) AS Missing_Values
FROM customer_churn
UNION ALL
SELECT 'WarehouseToHome',
       SUM(WarehouseToHome IS NULL)
FROM customer_churn

UNION ALL
SELECT 'HourSpendOnApp',
       SUM(HourSpendOnApp IS NULL)
FROM customer_churn

UNION ALL
SELECT 'OrderAmountHikeFromlastYear',
       SUM(OrderAmountHikeFromlastYear IS NULL)
FROM customer_churn

UNION ALL
SELECT 'DaySinceLastOrder',
       SUM(DaySinceLastOrder IS NULL)
FROM customer_churn

UNION ALL
SELECT 'CouponUsed',
       SUM(CouponUsed IS NULL)
FROM customer_churn

UNION ALL
SELECT 'OrderCount',
       SUM(OrderCount IS NULL)
FROM customer_churn;

-- Calculate Mean Values for Imputation

SELECT
    'WarehouseToHome' AS Column_Name,
    AVG(WarehouseToHome) AS Mean_Value,
    ROUND(AVG(WarehouseToHome)) AS Rounded_Value
FROM customer_churn

UNION ALL

SELECT
    'HourSpendOnApp',
    AVG(HourSpendOnApp),
    ROUND(AVG(HourSpendOnApp))
FROM customer_churn

UNION ALL

SELECT
    'OrderAmountHikeFromlastYear',
    AVG(OrderAmountHikeFromlastYear),
    ROUND(AVG(OrderAmountHikeFromlastYear))
FROM customer_churn

UNION ALL

SELECT
    'DaySinceLastOrder',
    AVG(DaySinceLastOrder),
    ROUND(AVG(DaySinceLastOrder))
FROM customer_churn;

-- Calculate Mode Values for Imputation

WITH Combined_Values AS
(
    SELECT 'Tenure' AS Column_Name, Tenure AS Column_Value
    FROM customer_churn
    WHERE Tenure IS NOT NULL

    UNION ALL

    SELECT 'CouponUsed', CouponUsed
    FROM customer_churn
    WHERE CouponUsed IS NOT NULL

    UNION ALL

    SELECT 'OrderCount', OrderCount
    FROM customer_churn
    WHERE OrderCount IS NOT NULL
),

Value_Frequencies AS
(
    SELECT
        Column_Name,
        Column_Value,
        COUNT(*) AS Frequency
    FROM Combined_Values
    GROUP BY Column_Name, Column_Value
),

Ranked_Values AS
(
    SELECT
        Column_Name,
        Column_Value,
        Frequency,
        RANK() OVER (
            PARTITION BY Column_Name
            ORDER BY Frequency DESC
        ) AS Value_Rank
    FROM Value_Frequencies
)

SELECT
    Column_Name,
    Column_Value AS Mode_Value,
    Frequency
FROM Ranked_Values
WHERE Value_Rank = 1
ORDER BY Column_Name;

-- ==========================================
-- MEAN IMPUTATION
-- ==========================================

-- WarehouseToHome: Replace NULL with 16

UPDATE customer_churn
SET WarehouseToHome = 16
WHERE CustomerID > 0
AND WarehouseToHome IS NULL;


-- HourSpendOnApp: Replace NULL with 3

UPDATE customer_churn
SET HourSpendOnApp = 3
WHERE CustomerID > 0
AND HourSpendOnApp IS NULL;


-- OrderAmountHikeFromlastYear: Replace NULL with 16

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = 16
WHERE CustomerID > 0
AND OrderAmountHikeFromlastYear IS NULL;


-- DaySinceLastOrder: Replace NULL with 5

UPDATE customer_churn
SET DaySinceLastOrder = 5
WHERE CustomerID > 0
AND DaySinceLastOrder IS NULL;

-- ==========================================
-- MODE IMPUTATION
-- ==========================================

-- Tenure: Replace NULL with 1

UPDATE customer_churn
SET Tenure = 1
WHERE CustomerID > 0
AND Tenure IS NULL;


-- CouponUsed: Replace NULL with 1

UPDATE customer_churn
SET CouponUsed = 1
WHERE CustomerID > 0
AND CouponUsed IS NULL;


-- OrderCount: Replace NULL with 2

UPDATE customer_churn
SET OrderCount = 2
WHERE CustomerID > 0
AND OrderCount IS NULL;

-- Verify Missing Values After Imputation

SELECT
    SUM(Tenure IS NULL) AS Missing_Tenure,
    SUM(WarehouseToHome IS NULL) AS Missing_WarehouseToHome,
    SUM(HourSpendOnApp IS NULL) AS Missing_HourSpendOnApp,
    SUM(OrderAmountHikeFromlastYear IS NULL) AS Missing_OrderAmountHike,
    SUM(DaySinceLastOrder IS NULL) AS Missing_DaySinceLastOrder,
    SUM(CouponUsed IS NULL) AS Missing_CouponUsed,
    SUM(OrderCount IS NULL) AS Missing_OrderCount
FROM customer_churn;


-- ==========================================
-- OUTLIER IDENTIFICATION
-- ==========================================

SELECT
    COUNT(*) AS Outlier_Count
FROM customer_churn
WHERE WarehouseToHome > 100;

SELECT *
FROM customer_churn
WHERE WarehouseToHome > 100
ORDER BY WarehouseToHome DESC;


-- ==========================================
-- OUTLIER REMOVAL
-- ==========================================

DELETE FROM customer_churn
WHERE CustomerID > 0
AND WarehouseToHome > 100;

-- Verify Remaining Outliers

SELECT
    COUNT(*) AS Remaining_Outliers
FROM customer_churn
WHERE WarehouseToHome > 100;

SELECT COUNT(*) AS Total_Customers_After_Cleaning
FROM customer_churn;

SELECT COUNT(*) AS Remaining_Outliers
FROM customer_churn
WHERE WarehouseToHome > 100;


-- Inspect Preferred Login Device
SELECT DISTINCT PreferredLoginDevice
FROM customer_churn
ORDER BY PreferredLoginDevice;

-- Inspect Preferred Order Category
SELECT DISTINCT PreferedOrderCat
FROM customer_churn
ORDER BY PreferedOrderCat;

-- Inspect Preferred Payment Mode
SELECT DISTINCT PreferredPaymentMode
FROM customer_churn
ORDER BY PreferredPaymentMode;

-- Check records requiring standardisation

SELECT 'PreferredLoginDevice - Phone' AS Correction,
       COUNT(*) AS Affected_Rows
FROM customer_churn
WHERE PreferredLoginDevice = 'Phone'

UNION ALL

SELECT 'PreferredOrderCat - Mobile',
       COUNT(*)
FROM customer_churn
WHERE PreferedOrderCat = 'Mobile'

UNION ALL

SELECT 'PreferredPaymentMode - COD',
       COUNT(*)
FROM customer_churn
WHERE PreferredPaymentMode = 'COD'

UNION ALL

SELECT 'PreferredPaymentMode - CC',
       COUNT(*)
FROM customer_churn
WHERE PreferredPaymentMode = 'CC';

-- 1. Standardise Preferred Login Device

UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE CustomerID > 0
AND PreferredLoginDevice = 'Phone';


-- 2. Standardise Preferred Order Category

UPDATE customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE CustomerID > 0
AND PreferedOrderCat = 'Mobile';


-- 3. Standardise COD

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE CustomerID > 0
AND PreferredPaymentMode = 'COD';


-- 4. Standardise CC

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE CustomerID > 0
AND PreferredPaymentMode = 'CC';

SELECT DISTINCT PreferredLoginDevice
FROM customer_churn;

SELECT DISTINCT PreferedOrderCat
FROM customer_churn;

SELECT DISTINCT PreferredPaymentMode
FROM customer_churn;

-- ==========================================
-- PHASE 4: DATA TRANSFORMATION
-- STEP 1: COLUMN RENAMING
-- ==========================================

USE ecomm;

-- Rename Preferred Order Category

ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;


-- Rename Hours Spent on App

ALTER TABLE customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;

DESCRIBE customer_churn;

-- Verify Renamed Columns

SHOW COLUMNS FROM customer_churn
WHERE Field IN ('PreferredOrderCat', 'HoursSpentOnApp');

-- ==========================================
-- STEP 2: CREATING NEW COLUMNS
-- ==========================================

-- Add ComplaintReceived column

ALTER TABLE customer_churn
ADD COLUMN ComplaintReceived VARCHAR(3);


-- Add ChurnStatus column

ALTER TABLE customer_churn
ADD COLUMN ChurnStatus VARCHAR(10);

-- Populate ComplaintReceived

UPDATE customer_churn
SET ComplaintReceived =
    CASE
        WHEN Complain = 1 THEN 'Yes'
        ELSE 'No'
    END
WHERE CustomerID > 0;

-- Populate ChurnStatus

UPDATE customer_churn
SET ChurnStatus =
    CASE
        WHEN Churn = 1 THEN 'Churned'
        ELSE 'Active'
    END
WHERE CustomerID > 0;

-- Verify ComplaintReceived

SELECT
    ComplaintReceived,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY ComplaintReceived;

-- Verify ChurnStatus

SELECT
    ChurnStatus,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY ChurnStatus;

-- ==========================================
-- STEP 3: COLUMN DROPPING
-- ==========================================

ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;

DESCRIBE customer_churn;

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

DESCRIBE customer_churn;