# 🏦 Banking Analytics Using SQL

## 📌 Project Overview

This project demonstrates an end-to-end SQL analytics solution for a banking environment. The analysis covers data cleaning, exploratory data analysis (EDA), business intelligence reporting, and advanced SQL techniques using realistic banking data.

The project is designed to simulate real-world banking operations and showcase how SQL can be used to transform raw data into actionable business insights.

---

## 🎯 Business Objectives

* Improve data quality through validation and cleaning.
* Analyze customer demographics and banking behavior.
* Evaluate branch performance and operational efficiency.
* Identify high-value customers for targeted marketing.
* Support risk management and fraud monitoring.
* Demonstrate advanced SQL concepts used in analytics projects.

---

## 🗂️ Database Architecture

The project consists of four interconnected tables:

### 1. Customers

Stores customer demographic and compliance information.

**Key Fields**

* CustomerID
* CustomerName
* Gender
* DOB
* Occupation
* AnnualIncome
* CreditScore
* KYCStatus

### 2. Accounts

Contains account information and balances.

**Key Fields**

* AccountID
* CustomerID
* BranchID
* AccountType
* Balance
* Status

### 3. Transactions

Stores transaction history and activity.

**Key Fields**

* TransactionID
* SenderAccountID
* ReceiverAccountID
* TransactionDate
* TransactionMode
* TransactionType
* Amount
* Status
* IsFlaggedFraud

### 4. Branches

Stores branch master information.

**Key Fields**

* BranchID
* BranchName
* City
* State
* IFSC

---

## 📊 Dataset Summary

| Dataset      |  Records |
| ------------ | -------: |
| Customers    |   5,050+ |
| Accounts     |   8,000+ |
| Transactions | 200,000+ |
| Branches     |       50 |

### Geographic Coverage

* Mumbai
* Bengaluru
* Delhi
* Chennai
* Hyderabad
* Pune
* Kolkata
* Ahmedabad

---

## 🧹 Data Cleaning & Validation

### Data Quality Issues Identified

#### Customers

* Duplicate customer records
* Missing phone numbers
* Invalid email formats
* Invalid phone lengths
* Leading/trailing spaces

#### Accounts

* Missing balances
* Status inconsistencies

#### Transactions

* Negative transaction amounts
* Zero-value transactions
* Fraud-flagged transactions

### Cleaning Techniques Used

* `ROW_NUMBER()` for duplicate removal
* `LTRIM()` and `RTRIM()` for text standardization
* Pattern validation using `LIKE`
* NULL audits and quality reporting

---

## 📈 Exploratory Data Analysis

### Customer Analysis

* Gender distribution
* Age segmentation
* Occupation analysis
* Income distribution
* Credit score analysis

### Account Analysis

* Account type distribution
* Account status breakdown
* Balance analysis
* Account opening trends

### Transaction Analysis

* Transaction volume
* Transaction modes
* Success vs failure rates
* Monthly activity trends

---

## 💡 Business Insights

### High-Value Customers

Identified top customers by:

* Total account balance
* Transaction activity

### Branch Performance

Analyzed:

* Deposit volume by branch
* Transaction volume by branch
* Customer concentration

### Customer Segmentation

Evaluated:

* Occupation-wise balances
* Income-based segments
* Multi-account customers

### Geographic Insights

* Top cities by deposits
* Regional customer concentration
* Market opportunities

---

## 🚀 Advanced SQL Concepts Used

### Window Functions

* ROW_NUMBER()
* RANK()
* DENSE_RANK()
* LAG()

### SQL Techniques

* Common Table Expressions (CTEs)
* Multi-table joins
* Aggregations
* Subqueries
* Ranking and segmentation analysis
* Trend analysis

---

## 📂 Project Structure

```text
Banking-Analytics-Using-SQL/
│
├── SQL Scripts
│   ├── 01_Data_Cleaning.sql
│   ├── 02_EDA.sql
│   ├── 03_Business_Insights.sql
│   └── 04_Advanced_SQL.sql
│
├── Dataset
│
└── README.md
```

## 🔑 Key Learnings

* Data quality assessment and remediation
* Banking domain analytics
* Customer segmentation strategies
* Branch performance measurement
* SQL window functions and CTEs
* Business-driven analytics and reporting

---

## 🛠️ Technologies Used

* SQL Server
* T-SQL
* Window Functions
* Common Table Expressions (CTEs)
* Aggregations & Joins
* Data Validation Techniques

---

## 📬 Contact

**Bhanu Prakash** 

If you found this project useful, feel free to connect and explore more analytics projects.
