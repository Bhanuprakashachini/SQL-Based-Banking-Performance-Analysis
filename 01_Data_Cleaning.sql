-- Customer Tabel

-- Check for duplicate CustomerIDs

SELECT CustomerID, COUNT(*) AS Duplicate_Count
FROM Customers
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- Remove CustomerID duplicates

WITH CTE AS (
	SELECT *,
	ROW_NUMBER() OVER(
		PARTITION BY CustomerID
		ORDER BY CustomerID
		) AS rn
	FROM Customers
)
DELETE FROM CTE
WHERE rn > 1;

-- Step 3: Verify duplicates removed

SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Check for Other Null Values

SELECT
SUM(CASE WHEN Phone IS NULL THEN 1 ELSE 0 END) AS Phone_Null,
SUM(CASE WHEN Email IS NULL THEN 1 ELSE 0 END) AS Email_null,
SUM(CASE WHEN Occupation IS NULL THEN 1 ELSE 0 END) AS Occupation_Null,
SUM(CASE WHEN AnnualIncome IS NULL THEN 1 ELSE 0 END) AS Income_Null,
SUM(CASE WHEN CreditScore IS NULL THEN 1 ELSE 0 END) AS CreditScore_Null
FROM Customers;

-- Found 244 missing phone numbers.
-- Kept as NULL because the actual values cannot be inferred reliably.

-- Check for leading/Trailing spaces

SELECT *
FROM Customers
WHERE CustomerName <> LTRIM(RTRIM(CustomerName))
OR City <> LTRIM(RTRIM(City))
OR State <> LTRIM(RTRIM(State))
OR Occupation <> LTRIM(RTRIM(Occupation));

--Check for Invalid emails

SELECT * 
FROM Customers
WHERE Email NOT LIKE '%@%.%';

-- Found 160 invalid email addresses.
-- No modification was made because the correct values
-- cannot be inferred reliably.

-- Checking Invalid phone Numbers

SELECT *
FROM Customers
WHERE LEN(CAST(PHONE AS varchar(20))) <> 10;

-- Found 91 invalid phone numbers (length <> 10).
-- No modification was made because the correct values
-- cannot be inferred reliably.

-- Acounts table

-- Check duplicate account IDs

SELECT AccountID, COUNT(*) AS Duplicate_Count
FROM Accounts
GROUP BY AccountID
HAVING COUNT(*) > 1;

-- Result: No duplicate AccountIDs found.

-- Check for Null values

SELECT
SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS CustomerID_Null,
SUM(CASE WHEN BranchID IS NULL THEN 1 ELSE 0 END) AS BranchID_Null,
SUM(CASE WHEN AccountType IS NULL THEN 1 ELSE 0 END) AS AccountType_Null,
SUM(CASE WHEN Balance IS NULL THEN 1 ELSE 0 END) AS Balance_Null,
SUM(CASE WHEN OpenDate IS NULL THEN 1 ELSE 0 END) AS OpenDate_Null,
SUM(CASE WHEN Status IS NULL THEN 1 ELSE 0 END) AS Status_Null,
SUM(CASE WHEN AccountClosedDate IS NULL THEN 1 ELSE 0 END) AS AccountClosedDate_Null
FROM Accounts;

-- Found 160 accounts with missing balance values.
-- Kept as NULL because the actual balance cannot be determined.

-- 7587 AccountClosedDate values are NULL.
-- This is expected because active accounts do not have a closing date.
-- No cleaning required.

-- Check Leading/trailing spaces

SELECT *
FROM Accounts
WHERE AccountType <> LTRIM(RTRIM(AccountType))
 OR Status <> LTRIM(RTRIM(Status));

-- No leading/trailing spaces found in AccountType and Status columns.

-- Check Negative balances

SELECT * 
FROM Accounts
WHERE Balance <= 0;

-- No accounts with negative balance found.

-- Invalid Account status

SELECT DISTINCT Status
FROM Accounts;

-- Validated Account Status values.
-- Found only valid statuses: Active, Closed, Dormant.
-- No cleaning required.

-- Branch Table

-- Check dublicate branchIDs

SELECT BranchID, COUNT(*) AS Duplicate_Count
FROM Branches
GROUP BY BranchID
HAVING COUNT(*) > 1;

-- No duplicate BranchIDs found.

-- Check Null values

SELECT
SUM(CASE WHEN BranchID IS NULL THEN 1 ELSE 0 END) AS BranchID_Null,
SUM(CASE WHEN BranchName IS NULL THEN 1 ELSE 0 END) AS BranchName_Null,
SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS City_Null,
SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS State_Null,
SUM(CASE WHEN IFSC IS NULL THEN 1 ELSE 0 END) AS IFSC_Null
FROM Branches;

-- No Null values found

-- Check leading/trailing spaces

SELECT *
FROM Branches
WHERE BranchName <> LTRIM(RTRIM(BranchName))
OR City <> LTRIM(RTRIM(City))
OR State<> LTRIM(RTRIM(State))
OR IFSC <> LTRIM(RTRIM(IFSC));

-- No records found

-- Check duplicate IFSC Codes

SELECT IFSC, COUNT(*) AS Duplicate_Count
FROM Branches
GROUP BY IFSC
HAVING COUNT(*) > 1;

-- NO duplicate IFSC Code Found

-- Check inconsistent state name

SELECT DISTINCT State
FROM Branches
ORDER BY State;

-- no issues found

-- Transaction table

-- Check duplicate TransactionIDs

SELECT TransactionID, COUNT(*) AS Duplicate_Count
FROM Transactions
GROUP BY TransactionID
HAVING COUNT(*) >1;

-- No duplicates Found

-- check NULL Values

SELECT
SUM(CASE WHEN SenderAccountID IS NULL THEN 1 ELSE 0 END) AS SenderAccountID_Null,
SUM(CASE WHEN ReceiverAccountID IS NULL THEN 1 ELSE 0 END) AS ReceiverAccountID_Null,
SUM(CASE WHEN ExternalEntity IS NULL THEN 1 ELSE 0 END) AS ExternalEntity_Null,
SUM(CASE WHEN TransactionDate IS NULL THEN 1 ELSE 0 END) AS TransactionDate_Null,
SUM(CASE WHEN TransactionMode IS NULL THEN 1 ELSE 0 END) AS TransactionMode_Null,
SUM(CASE WHEN TransactionType IS NULL THEN 1 ELSE 0 END) AS TransactionType_Null,
SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS Amount_Null,
SUM(CASE WHEN Status IS NULL THEN 1 ELSE 0 END) AS Status_Null,
SUM(CASE WHEN MerchantCategory IS NULL THEN 1 ELSE 0 END) AS MerchantCategory_Null
FROM Transactions;

-- ReceiverAccountID and ExternalEntity contain NULL values
-- by design. Internal transfers have ReceiverAccountID,
-- while external payments have ExternalEntity.
-- No cleaning required.

-- Found 991 transactions with missing Amount values.
-- Kept as NULL because the actual transaction amount
-- cannot be inferred reliably.

-- checking for any negative transaction amount

SELECT *
FROM Transactions
WHERE Amount <= 0;

-- Found 1004 transactions with Amount = 0.
-- No modification was made because zero-value transactions
-- may represent failed, reversed, or system-generated transactions.

-- Check Transaction status values

SELECT DISTINCT Status
FROM Transactions;

-- Validated Transaction Status values.
-- Found only valid statuses: Pending, Failed, Success.
-- No cleaning required.

-- Check transaction modes 

SELECT DISTINCT TransactionMode
FROM Transactions;

-- Validated Transaction Mode values.
-- Found only valid transaction modes.
-- No cleaning required.

