\# E-Commerce Customer Churn Analysis Using MySQL



\## Project Overview



This project focuses on analysing customer churn patterns in an e-commerce business using MySQL.



The objective is to explore customer behaviour, identify churn-related patterns, examine purchasing preferences and understand factors associated with customer retention.



The project involves database creation, data cleaning, data transformation, exploratory data analysis and SQL JOIN operations using a customer churn dataset.



\## Problem Statement



E-commerce businesses face challenges in understanding why customers discontinue their engagement with a platform.



This project analyses historical customer data, including tenure, preferred payment modes, satisfaction scores, purchasing behaviour and complaint records, to identify patterns associated with customer churn.



The analysis aims to provide meaningful insights that can support customer retention strategies and improve customer satisfaction.



\## Tools and Technologies



\- \*\*Database:\*\* MySQL

\- \*\*SQL Environment:\*\* MySQL Workbench

\- \*\*Version Control:\*\* GitHub

\- \*\*Language:\*\* SQL



\## Dataset



The project uses an e-commerce customer churn dataset containing customer information and purchasing-related attributes.



The original dataset consists of \*\*5,630 customer records and 20 columns\*\*.



The dataset includes information such as:



\- Customer ID

\- Churn status

\- Tenure

\- Preferred login device

\- City tier

\- Warehouse-to-home distance

\- Preferred payment mode

\- Gender

\- App usage

\- Preferred order category

\- Satisfaction score

\- Marital status

\- Complaint information

\- Order count

\- Coupon usage

\- Cashback amount



\## Project Objectives



The project is divided into three major analytical stages:



\### 1. Data Cleaning



\- Identifying missing values.

\- Imputing missing numerical values using mean.

\- Imputing missing values using mode.

\- Removing specified outliers from the `WarehouseToHome` column.

\- Standardising inconsistent categorical values.

\- Ensuring consistency in payment mode and device categories.



\### 2. Data Transformation



\- Renaming columns for consistency.

\- Creating a `ComplaintReceived` column.

\- Creating a `ChurnStatus` column.

\- Removing the original `Churn` and `Complain` columns after transformation.



\### 3. Data Exploration and Analysis



The project addresses 17 analytical questions, covering:



\- Active and churned customer distribution.

\- Average tenure and total cashback of churned customers.

\- Complaint percentage among churned customers.

\- Churn distribution across city tiers and product categories.

\- Preferred payment modes among active customers.

\- Order amount increase among single customers.

\- Device registration patterns among UPI users.

\- Customer distribution by city tier.

\- Coupon usage by gender.

\- Customer count and maximum app usage by order category.

\- Order count among credit card users with maximum satisfaction scores.

\- Average satisfaction among customers who complained.

\- Preferred categories among customers using more than five coupons.

\- Top three categories by average cashback.

\- Payment modes based on average tenure and total orders.

\- Warehouse-to-home distance categorisation and churn breakdown.

\- Order details of married customers living in City Tier 1 with above-average order counts.



\## SQL Concepts and Techniques Used



The project demonstrates practical implementation of the following SQL concepts:



\- Database creation and selection

\- DDL (Data Definition Language)

\- DML (Data Manipulation Language)

\- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`, `MAX()`

\- Conditional expressions: `CASE`

\- Filtering using `WHERE`

\- Grouping using `GROUP BY`

\- Group filtering using `HAVING`

\- Sorting using `ORDER BY`

\- Removing duplicates using `DISTINCT`

\- Limiting results using `LIMIT`

\- Subqueries

\- Table creation and data insertion

\- INNER JOIN

\- NULL value identification and handling

\- Column renaming and dropping



\## Customer Returns and JOIN Analysis



A separate table named `customer\_returns` was created in the `ecomm` database.



The table contains eight return records with the following attributes:



\- ReturnID

\- CustomerID

\- ReturnDate

\- RefundAmount



An INNER JOIN was performed between `customer\_returns` and `customer\_churn` using `CustomerID`.



The analysis retrieves return details along with customer information for customers who have both churned and made complaints.



\*\*Result:\*\* Three matching records were returned.



\## Key Results



| Metric | Result |

|---|---:|

| Original customer records | 5,630 |

| Records after outlier removal | 5,628 |

| Active customers | 4,680 |

| Churned customers | 948 |

| Churned customers who complained | 508 |

| Complaint percentage among churned customers | 53.59% |

| Warehouse distance categories | 4 |

| Customer return records inserted | 8 |

| Matching records from INNER JOIN | 3 |



\### Additional Observations



\- Active customers represent the larger share of the dataset.

\- The Far Distance category contains the highest number of customers.

\- The Far Distance category also has the highest number of churned customers.

\- Debit Card is the most preferred payment mode among active customers.



\## Project Folder Structure



```text

Module\_End\_Assignment-MySQL

│

├── Screenshots

│   ├── Data\_Cleaning

│   ├── Data\_Exploration\_and\_Analysis

│   └── Joins\_and\_Returns

│

├── 00\_Database\_Connection\_Setup.sql

├── 01\_Database\_Setup\_and\_Data\_Import.sql

├── 02\_Data\_Cleaning.sql

├── 03\_Data\_Exploration\_and\_Analysis.sql

├── E-Commerce Customer churn db.sql

└── README.md

```



\## How to Run the Project



1\. Install MySQL Server and MySQL Workbench.

2\. Open the database connection setup script.

3\. Create and select the `ecomm` database.

4\. Import the original customer churn dataset.

5\. Execute the database setup and data import script.

6\. Execute the data cleaning script.

7\. Execute the data exploration and analysis script.



\*\*Important:\*\* The scripts should be executed in the correct sequence. The data import and cleaning scripts modify database contents. Avoid executing the complete workflow again on an already processed database without first restoring the original dataset.



\## Conclusion



This project provided practical experience in using MySQL to manage, clean, transform and analyse customer data.



Through SQL queries and aggregate analysis, the project explored customer churn patterns, purchasing preferences, customer complaints, warehouse distance categories and return behaviour.



It demonstrates the application of relational database concepts and SQL-based analytical techniques to an e-commerce business problem.



\---



\*\*Project:\*\* E-Commerce Customer Churn Analysis

\*\*Author :\*\* GLORIYA V. JOHNSON 

\*\*Database:\*\* MySQL  

\*\*Category:\*\* Data Analytics | SQL | Database Management

