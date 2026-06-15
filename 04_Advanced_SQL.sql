
-- Customers with Above Average Account Balance

WITH CustomerBalance AS
(
	SELECT
		c.CustomerID, c.CustomerName, SUM(a.Balance) AS Total_Balance
	FROM Customers c
	INNER JOIN Accounts a ON c.CustomerID = a.CustomerID
	GROUP BY c.CustomerID, c.CustomerName

)

SELECT *
FROM CustomerBalance
WHERE Total_Balance >
(
	SELECT AVG(Total_Balance)
	FROM CustomerBalance
)
ORDER BY Total_Balance DESC;

-- Accounts with Balance Greater Than Their Branch Average

SELECT AccountID, CustomerID, BranchID, Balance
FROM Accounts a1
WHERE Balance >
(
	SELECT AVG(Balance)
	FROM Accounts a2
	WHERE a1.BranchID = a2.BranchID
);

-- Latest Transaction of Every Customer Using ROW_NUMBER()

WITH LatestTransaction AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        t.TransactionID,
        t.TransactionDate,
        t.Amount,
        ROW_NUMBER() OVER
        (
            PARTITION BY c.CustomerID
            ORDER BY t.TransactionDate DESC
        ) AS rn
    FROM Customers c
    INNER JOIN Accounts a
        ON c.CustomerID = a.CustomerID
    INNER JOIN Transactions t
        ON a.AccountID = t.SenderAccountID
)
SELECT
    CustomerID,
    CustomerName,
    TransactionID,
    TransactionDate,
    Amount
FROM LatestTransaction
WHERE rn = 1
ORDER BY TransactionDate DESC;

-- Rank Customers Within Each State Using DENSE_RANK()

SELECT CustomerID, CustomerName, State, AnnualIncome,
DENSE_RANK() OVER
(
    PARTITION BY State
    ORDER BY AnnualIncome DESC
) AS Income_Rank
FROM Customers
ORDER BY State, Income_Rank;

-- Comapre Monthly Transaction Count with Previous Month Using LAG()

WITH MonthlyTransactions AS
(
    SELECT
        YEAR(TransactionDate) AS Year,
        MONTH(TransactionDate) AS Month,
        COUNT(*) AS Total_Transactions
    FROM Transactions
    GROUP BY
        YEAR(TransactionDate),
        MONTH(TransactionDate)
)

SELECT
    Year,
    Month,
    Total_Transactions,
    LAG(Total_Transactions, 1) OVER
    (
        ORDER BY Year, Month
    ) AS Previous_Month_Transactions
FROM MonthlyTransactions
ORDER BY Year,Month;

-- Running Total of Monthly Transaction Amount 

WITH MonthlyAmount AS
(
    SELECT
        YEAR(TransactionDate) AS Year,
        MONTH(TransactionDate) AS Month,
        SUM(Amount) AS Monthly_Amount
    FROM Transactions
    GROUP BY
        YEAR(TransactionDate),
        MONTH(TransactionDate)
)
SELECT
    Year, Month, Monthly_Amount,
    SUM(Monthly_Amount) OVER
    (
        ORDER BY Year, Month
    ) AS Running_Total
FROM MonthlyAmount
ORDER BY Year, Month;

