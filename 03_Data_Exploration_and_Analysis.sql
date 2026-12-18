USE ecomm;

-- 1. Count of Churned and Active Customers

SELECT
    ChurnStatus,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY ChurnStatus
ORDER BY Customer_Count DESC;

-- 2. Average Tenure and Total Cashback
-- for Churned Customers

SELECT
    ROUND(AVG(Tenure), 2) AS Average_Tenure,
    SUM(CashbackAmount) AS Total_Cashback
FROM customer_churn
WHERE ChurnStatus = 'Churned';

-- 3. Percentage of Churned Customers Who Complained

SELECT
    COUNT(*) AS Total_Churned_Customers,
    SUM(ComplaintReceived = 'Yes') AS Churned_Customers_Complained,
    ROUND(
        SUM(ComplaintReceived = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Complaint_Percentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';

-- 4. City Tier with Highest Churned Customers
-- in Laptop & Accessory Category

SELECT
    CityTier,
    COUNT(*) AS Churned_Customer_Count
FROM customer_churn
WHERE ChurnStatus = 'Churned'
AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY Churned_Customer_Count DESC;

-- 5. Most Preferred Payment Mode Among Active Customers

SELECT
    PreferredPaymentMode,
    COUNT(*) AS Customer_Count
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY Customer_Count DESC;

-- 6. Total Order Amount Hike
-- Single Customers Who Prefer Mobile Phone

SELECT
    SUM(OrderAmountHikeFromlastYear) AS Total_Order_Amount_Hike
FROM customer_churn
WHERE MaritalStatus = 'Single'
AND PreferredOrderCat = 'Mobile Phone';

-- 7. Average Devices Registered
-- Among UPI Users

SELECT
    ROUND(AVG(NumberOfDeviceRegistered), 2)
    AS Average_Devices_Registered
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';

-- 8. City Tier with Highest Number of Customers

SELECT
    CityTier,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY CityTier
ORDER BY Customer_Count DESC;

-- 9. Gender That Utilized the Highest Number of Coupons

SELECT
    Gender,
    SUM(CouponUsed) AS Total_Coupons_Used
FROM customer_churn
GROUP BY Gender
ORDER BY Total_Coupons_Used DESC;

-- 10. Customer Count and Maximum Hours Spent
-- in Each Preferred Order Category

SELECT
    PreferredOrderCat,
    COUNT(*) AS Customer_Count,
    MAX(HoursSpentOnApp) AS Maximum_Hours_Spent
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY Customer_Count DESC;

-- 11. Total Order Count for Credit Card Users
-- with Maximum Satisfaction Score

SELECT
    SUM(OrderCount) AS Total_Order_Count
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = 5;

-- 12. Average Satisfaction Score of Customers
-- Who Have Complained

SELECT
    ROUND(AVG(SatisfactionScore), 2) AS Average_Satisfaction_Score
FROM customer_churn
WHERE ComplaintReceived = 'Yes';

-- 13. Preferred Order Category Among Customers
-- Who Used More Than 5 Coupons

SELECT DISTINCT
    PreferredOrderCat
FROM customer_churn
WHERE CouponUsed > 5
ORDER BY PreferredOrderCat;

-- 14. Top 3 Preferred Order Categories
-- with Highest Average Cashback Amount

SELECT
    PreferredOrderCat,
    ROUND(AVG(CashbackAmount), 2) AS Average_Cashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY Average_Cashback DESC
LIMIT 3;

USE ecomm;

-- 15. Preferred Payment Modes of Customers
-- With Average Tenure of 10 Months
-- And More Than 500 Total Orders

SELECT
    PreferredPaymentMode,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Tenure), 2) AS Average_Tenure,
    SUM(OrderCount) AS Total_Orders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING ROUND(AVG(Tenure), 0) = 10
AND SUM(OrderCount) > 500
ORDER BY Total_Orders DESC;

-- 16. Warehouse Distance Categorisation
-- And Churn Status Breakdown for Each Distance Category

SELECT
    CASE
        WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
        WHEN WarehouseToHome <= 10 THEN 'Close Distance'
        WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
        ELSE 'Far Distance'
    END AS Distance_Category,

    ChurnStatus,
    COUNT(*) AS Customer_Count

FROM customer_churn

GROUP BY
    Distance_Category,
    ChurnStatus

ORDER BY
    CASE Distance_Category
        WHEN 'Very Close Distance' THEN 1
        WHEN 'Close Distance' THEN 2
        WHEN 'Moderate Distance' THEN 3
        WHEN 'Far Distance' THEN 4
    END,
    ChurnStatus;
   
   
-- 17. Order Details of Married Customers
-- Living in City Tier 1
-- With Above-Average Order Counts

SELECT *
FROM customer_churn
WHERE MaritalStatus = 'Married'
  AND CityTier = 1
  AND OrderCount > (
      SELECT AVG(OrderCount)
      FROM customer_churn
  );
  
  
-- 18(a). Create Customer Returns Table
-- And Insert the Given Return Records

CREATE TABLE IF NOT EXISTS customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);

-- Insert the 8 Customer Return Records

INSERT IGNORE INTO customer_returns
    (ReturnID, CustomerID, ReturnDate, RefundAmount)
VALUES
    (1001, 50022, '2023-01-01', 2130),
    (1002, 50316, '2023-01-23', 2000),
    (1003, 51099, '2023-02-14', 2290),
    (1004, 52321, '2023-03-08', 2510),
    (1005, 52928, '2023-03-20', 3000),
    (1006, 53749, '2023-04-17', 1740),
    (1007, 54206, '2023-04-21', 3250),
    (1008, 54838, '2023-04-30', 1990);
    
-- Verify Customer Returns Table

SHOW TABLES LIKE 'customer_returns';

-- Display All Customer Return Records

SELECT *
FROM customer_returns;


-- 18(b). Return Details Along With Customer Details
-- For Customers Who Have Churned
-- And Have Made Complaints

SELECT
    cr.ReturnID,
    cr.CustomerID,
    cr.ReturnDate,
    cr.RefundAmount,
    cc.Tenure,
    cc.PreferredLoginDevice,
    cc.CityTier,
    cc.WarehouseToHome,
    cc.PreferredPaymentMode,
    cc.Gender,
    cc.HoursSpentOnApp,
    cc.NumberOfDeviceRegistered,
    cc.PreferredOrderCat,
    cc.SatisfactionScore,
    cc.MaritalStatus,
    cc.NumberOfAddress,
    cc.OrderAmountHikeFromlastYear,
    cc.CouponUsed,
    cc.OrderCount,
    cc.DaySinceLastOrder,
    cc.CashbackAmount,
    cc.ComplaintReceived,
    cc.ChurnStatus

FROM customer_returns AS cr

INNER JOIN customer_churn AS cc
    ON cr.CustomerID = cc.CustomerID

WHERE cc.ChurnStatus = 'Churned'
  AND cc.ComplaintReceived = 'Yes';