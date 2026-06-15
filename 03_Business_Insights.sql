-- Top 10 Customers by Total Account balance

SELECT TOP 10 c.CustomerID, c.CustomerName, SUM(a.Balance) AS Total_Balance
FROM Customers c
INNER JOIN Accounts a 
	ON c.CustomerID = a.CustomerID
GROUP BY 
	c.CustomerID, c.CustomerName
ORDER BY Total_Balance DESC

-- Business Insight:

-- Identifies the bank's highest-value customers based on
-- their combined account balances. This analysis helps the
-- bank target premium customers for personalized services,
-- wealth management products, and customer retention programs.


-- Top 10 Customers by Total Transaction Amount

SELECT TOP 10 c.CustomerID, c.CustomerName, SUM(t.Amount) AS Total_Transaction_Amount
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
INNER JOIN Transactions t ON a.AccountID = t.senderAccountID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY Total_Transaction_Amount DESC;

-- Business Insight:
-- Identifies customers with the highest transaction value.
-- These customers are important for relationship management,
-- premium banking services, and high-value customer retention.
 
-- Branch with the Highest Total Deposits

SELECT b.BranchID, b.BranchName, SUM(a.Balance) AS Total_Depoits
FROM Branches b
INNER JOIN Accounts a ON b.BranchID = a.BranchID
GROUP BY b.BranchID, b.BranchName
ORDER BY Total_Depoits DESC;

-- Business Insight:
-- Identifies branches holding the highest total customer
-- deposits. This helps management understand which branches
-- contribute the most to the bank's deposit base and can
-- support branch-level performance evaluation.

-- Branch with the Highest Transaction volume

SELECT b.BranchID, b.BranchName, COUNT(t.transactionID) AS Total_Transactions
FROM Branches B
INNER JOIN Accounts a ON b.BranchID = a.BranchID
INNER JOIN Transactions t ON a.AccountID = t.SenderAccountID
GROUP BY b.BranchID, b.BranchName ORDER BY Total_Transactions DESC;

-- Business Insight:
-- Identifies branches processing the highest number of
-- transactions. This helps the bank measure branch activity,
-- customer engagement, and operational workload, enabling
-- better resource allocation and performance monitoring.

-- Average Account Balance by Occupation

SELECT c.Occupation, AVG(CAST(a.Balance AS DECIMAL(18,2))) AS Average_Balance
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.Occupation
ORDER BY Average_Balance DESC;

-- Business Insight:
-- Calculates the average account balance for each occupation.
-- This helps the bank identify high-value customer segments
-- and design targeted financial products and marketing campaigns.

-- Top 10 Cities by Total Deposits

SELECT TOP 10 c.City, SUM(a.Balance) AS Total_Deposits
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.City
ORDER BY Total_Deposits DESC;

-- Business Insight:
-- Identifies the cities contributing the highest total
-- deposits to the bank. This helps management understand
-- regional market strength and prioritize expansion,
-- marketing, and investment opportunities in high-value cities.

-- Customers Having Multiple Accounts

SELECT c.CustomerID, c.CustomerName, COUNT(a.AccountID) AS Total_Accounts
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(a.AccountID) > 1
ORDER BY Total_Accounts DESC;

-- Business Insight:
-- Identifies customers who maintain multiple accounts with
-- the bank. These customers are likely to have stronger
-- banking relationships and may be ideal candidates for
-- cross-selling financial products and premium services.

-- Dormant Accounts with Balance Greater Than ₹1 lakh

SELECT a.AccountID, c.CustomerID, c.CustomerName, a.Balance
FROM Accounts a
INNER JOIN Customers c ON a.CustomerID = c.CustomerID
WHERE a.Status = 'Dormant' AND a.Balance > 100000
ORDER BY a.Balance DESC;

-- Business Insight:
-- Identifies dormant accounts with significant balances.
-- These customers may be re-engaged through targeted
-- campaigns, relationship managers, or special banking
-- offers to increase account activity.

-- Top 10 Customers by Number of Transactions

SELECT TOP 10 c.CustomerID, c.CustomerName, COUNT(t.TransactionID) AS Total_Transactions
FROM Customers c
INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
INNER JOIN Transactions t ON a.AccountID = t.SenderAccountID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY Total_Transactions DESC;

-- Business Insight:
-- Identifies the bank's most active customers based on
-- transaction frequency. These customers are highly engaged
-- and can be targeted for loyalty programs and premium services.

-- Transaction Success Rate

SELECT Status, COUNT(*) AS Total_Transactions,
	ROUND(
		COUNT(*) * 100.0 /
		(SELECT COUNT(*) FROM Transactions),
		2
	) AS Percentage
FROM Transactions
GROUP BY Status;

-- Business Insight:
-- Measures the percentage of successful, failed, and pending
-- transactions. This KPI helps monitor system reliability
-- and operational performance.

-- TOP 10 Branches by Total Transaction Value

SELECT TOP 10 b.BranchID, b.BranchName, SUM(t.Amount) AS Total_Transaction_value
FROM Branches b
INNER JOIN Accounts a ON b.BranchID = a.BranchID
INNER JOIN Transactions t ON a.AccountID = t.SenderAccountID
GROUP BY b.BranchID, b.BranchName
ORDER BY Total_Transaction_value DESC;

-- Business Insight:
-- Identifies the branches generating the highest transaction
-- value. This helps management evaluate branch performance,
-- allocate resources efficiently, and identify high-performing
-- locations for business growth.