
-- Dataset Overview

-- Total Customers

SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Total Accounts

SELECT COUNT(*) AS Total_Accounts
FROM Accounts

-- Total Branches

SELECT COUNT(*) AS Total_Branches
FROM Branches

-- Total Transactions

SELECT COUNT(*) AS Total_Transactions
FROM Transactions;

------------- Customer Analysis ---------------------

-- Gender Distribution

SELECT Gender, COUNT(*) AS Total_Customers
FROM Customers
GROUP BY Gender
ORDER BY Total_Customers DESC;

-- Customers by State

SELECT State, COUNT(*) AS Total_Customers
FROM Customers
GROUP BY State
ORDER BY Total_Customers DESC;

-- Customers by Occupation

SELECT Occupation, COUNT(*) AS Total_Customers
FROM Customers
GROUP BY Occupation
ORDER BY Total_Customers DESC;

-- KYC Status Distribution

SELECT KYCStatus, COUNT(*) AS Total_Customers
FROM Customers
GROUP BY KYCStatus;

-- Average Annual Income

SELECT
	AVG(AnnualIncome) AS Average_Income,
	MIN(AnnualIncome) AS Minimum_Income,
	MAX(AnnualIncome) AS Maximum_Income
FROM Customers;

-- Credit Score Statistics

SELECT
AVG(CreditScore) AS Average_CreditScore,
AVG(CreditScore) AS Minimum_CreditScore,
AVG(CreditScore) AS Maximum_CreditScore
FROM Customers;

-- Top 10 Highest Income Customers

SELECT TOP 10 CustomerName, Occupation, AnnualIncome
FROM Customers
ORDER BY AnnualIncome DESC;

------------------ Account analysis ----------------------

-- Account Type Distribution

SELECT AccountType, COUNT(*) AS Total_Accounts
FROM Accounts
GROUP BY AccountType
ORDER BY Total_Accounts DESC;

-- Account Status Distribution

SELECT Status, COUNT(*) AS Total_Accounts
FROM Accounts
GROUP BY Status
Order by Total_Accounts DESC;

-- Total bank Balance

SELECT SUM(Balance) AS Total_Balance
FROM Accounts;

-- Average Account Balance

SELECT AVG(CAST(Balance AS decimal(18,2))) AS Average_Balance
FROM Accounts;

-- Minimum and Maximum Balance

SELECT
 MIN(Balance) AS Minimum_Balance,
 MAX(Balance) AS Maximum_Balance
FROM Accounts;

-- Top 10 Accounts by Balance

SELECT TOP 10 AccountID, CustomerID, Balance
FROM Accounts
ORDER BY Balance DESC;

-- Accounts by Branch

SELECT BranchID, COUNT(*) AS Total_Accounts
FROM Accounts
GROUP BY BranchID
ORDER BY Total_Accounts DESC;

-- Average Balance by Account Type

SELECT AccountType, AVG(CAST(Balance AS decimal(18,2))) AS Average_Balance
FROM Accounts
GROUP BY AccountType;

-- Dormant accounts

SELECT *
FROM Accounts
WHERE Status = 'Dormant';

-- Closed Accounts

SELECT *
FROM Accounts
WHERE Status = 'Closed';

------------------- Transaction Analysis  ------------------

-- Transaction status Distribution

SELECT Status, COUNT(*) AS Total_transactions
FROM Transactions
GROUP BY Status
ORDER BY Total_transactions DESC;

-- Transaction Mode Distribution

SELECT TransactionMode, COUNT(*) AS Total_Transactions
FROM Transactions
GROUP BY TransactionMode
ORDER BY Total_Transactions DESC;

-- Transaction Type Distribution

SELECT TransactionType, COUNT(*) AS Total_Transactions
FROM Transactions
GROUP BY TransactionType;

-- Total Transaction Amount

SELECT SUM(CAST(Amount AS DECIMAL(18,2))) AS Total_Transaction_Amount
FROM Transactions;

-- Average Transaction Amount

SELECT AVG(CAST(Amount AS DECIMAL(18,2))) AS Average_Transaction_Amount
FROM Transactions;

-- Largest Transaction

SELECT TOP 10 *
FROM Transactions
ORDER BY Amount DESC;

-- Failed Transcations

SELECT *
FROM Transactions
WHERE Status = 'Failed';

-- Pending Transactions

SELECT *
FROM Transactions
WHERE Status = 'Pending';

-- Merchant Category Distribution

SELECT MerchantCategory, COUNT(*) AS Total_transactions
FROM Transactions
GROUP BY MerchantCategory
ORDER BY Total_transactions DESC;

-- Fraud Flag Analysis

SELECT IsFlaggedFraud, COUNT(*) AS Total
FROM Transactions
GROUP BY IsFlaggedFraud;

-- Monthly Transaction Trend

SELECT
YEAR(TransactionDate) AS Year,
MONTH(TransactionDate) AS Month,
COUNT(*) AS Total_Transactions
FROM Transactions
GROUP BY
YEAR(TransactionDate),
MONTH(TransactionDate)
ORDER BY
Year DESC, Month DESC;

-- Monthly Transaction Value

SELECT
YEAR(TransactionDate) AS Year,
MONTH(TransactionDate) AS Month,
SUM(CAST(Amount AS DECIMAL(18,2))) AS Total_Amount
FROM Transactions
GROUP BY
YEAR(TransactionDate),
MONTH(TransactionDate)
ORDER BY
Year DESC, Month DESC;
