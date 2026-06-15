"""
Comprehensive Banking Dataset Generator for Data Analytics Portfolio
Generates realistic, relational banking data with behavioral patterns and dirty data
"""
# pyrefly: ignore [missing-import]

import pandas as pd
import numpy as np
from faker import Faker
from datetime import datetime, timedelta
import random

# Initialize Faker with Indian locale
fake = Faker('en_IN')
Faker.seed(42)
np.random.seed(42)
random.seed(42)

print("=" * 80)
print("BANKING DATASET GENERATOR - Comprehensive Relational Dataset")
print("=" * 80)

# ============================================================================
# 1. BRANCHES DATAFRAME (50 rows)
# ============================================================================
print("\n[STEP 1/5] Generating Branches DataFrame...")

cities_list = ['Mumbai', 'Bengaluru', 'Delhi', 'Chennai', 'Hyderabad', 'Pune', 'Kolkata', 'Ahmedabad']
branches_data = []

for i in range(1, 51):
    branch_id = f"B{i:04d}"
    branch_name = fake.company() + " Bank"
    
    # Pick a city and apply dirty data rules (10% lowercase, 10% uppercase)
    city = random.choice(cities_list)
    rand = random.random()
    if rand < 0.10:
        city = city.lower()
    elif rand < 0.20:
        city = city.upper()
    
    # Map city to state (simplified Indian geography)
    state_mapping = {
        'mumbai': 'Maharashtra',
        'bengaluru': 'Karnataka',
        'delhi': 'Delhi',
        'chennai': 'Tamil Nadu',
        'hyderabad': 'Telangana',
        'pune': 'Maharashtra',
        'kolkata': 'West Bengal',
        'ahmedabad': 'Gujarat'
    }
    state = state_mapping.get(city.lower(), 'India')
    
    # IFSC Code: Format SBIN0XXXXX (SBI format)
    ifsc = f"SBIN0{i:05d}"
    
    branches_data.append({
        'BranchID': branch_id,
        'BranchName': branch_name,
        'City': city,
        'State': state,
        'IFSC': ifsc
    })

df_branches = pd.DataFrame(branches_data)
print(f"✓ Generated {len(df_branches)} branch records")
print(f"  Sample: {df_branches.head(2).to_dict('records')}")

# ============================================================================
# 2. CUSTOMERS DATAFRAME (5000 rows)
# ============================================================================
print("\n[STEP 2/5] Generating Customers DataFrame...")

kyc_statuses = ['Approved', 'Pending', 'Rejected']
kyc_weights = [0.85, 0.10, 0.05]

customers_data = []

for i in range(1, 5001):
    customer_id = f"C{i:05d}"
    
    # Name with 5% extra spaces (dirty data)
    name = fake.name()
    if random.random() < 0.05:
        name = "  " + name + "  "
    
    gender = random.choice(['Male', 'Female'])
    
    # DOB: Random date in the past 60 years (adults)
    dob = fake.date_of_birth(minimum_age=18, maximum_age=80)
    
    # Phone: 5% missing, 2% invalid lengths
    if random.random() < 0.05:
        phone = np.nan
    elif random.random() < 0.02:
        phone = fake.numerify('####')  # Too short
    else:
        phone = fake.numerify('9#########')
    
    # Email: 3% missing '@' symbol
    email = fake.email()
    if random.random() < 0.03:
        email = email.replace('@', '')
    
    # Location based on branches
    city = random.choice(cities_list)
    state = state_mapping.get(city.lower(), 'India')
    
    occupation = random.choice(['Engineer', 'Doctor', 'Teacher', 'Manager', 'Architect', 
                                'Analyst', 'Consultant', 'Entrepreneur', 'Accountant', 'Executive'])
    
    # Annual Income: 2L to 35L (in Rupees)
    annual_income = random.randint(200000, 3500000)
    
    # Credit Score: 300-900
    credit_score = random.randint(300, 900)
    
    # Join Date: Last 5 years
    join_date = fake.date_between(start_date='-5y', end_date='today')
    
    # KYC Status with weights
    kyc_status = np.random.choice(kyc_statuses, p=kyc_weights)
    
    customers_data.append({
        'CustomerID': customer_id,
        'CustomerName': name,
        'Gender': gender,
        'DOB': dob,
        'Phone': phone,
        'Email': email,
        'City': city,
        'State': state,
        'Occupation': occupation,
        'AnnualIncome': annual_income,
        'CreditScore': credit_score,
        'JoinDate': join_date,
        'KYCStatus': kyc_status
    })

df_customers = pd.DataFrame(customers_data)

# Add 50 duplicate rows to simulate system errors
duplicate_rows = df_customers.sample(n=50, random_state=42).copy()
df_customers = pd.concat([df_customers, duplicate_rows], ignore_index=True)

print(f"✓ Generated {len(df_customers)} customer records (including 50 duplicates)")
print(f"  Sample: {df_customers.iloc[0:1].to_dict('records')}")

# ============================================================================
# 3. ACCOUNTS DATAFRAME (8000 rows)
# ============================================================================
print("\n[STEP 3/5] Generating Accounts DataFrame...")

account_types = ['Savings', 'Current', 'Salary']
account_type_weights = [0.70, 0.15, 0.15]

account_statuses = ['Active', 'Dormant', 'Closed']
account_status_weights = [0.80, 0.15, 0.05]

accounts_data = []

for i in range(1, 8001):
    account_id = f"A{i:06d}"
    
    # Pick valid CustomerID from customers dataframe
    customer_id = random.choice(df_customers['CustomerID'].values)
    # Get the customer's join date to ensure account open date is after join date
    customer_row = df_customers[df_customers['CustomerID'] == customer_id].iloc[0]
    customer_join_date = pd.to_datetime(customer_row['JoinDate'])
    
    # Pick valid BranchID from branches
    branch_id = random.choice(df_branches['BranchID'].values)
    
    # Account Type with skewed weights
    account_type = np.random.choice(account_types, p=account_type_weights)
    
    # Balance: 0 to 5L
    balance = random.uniform(0, 500000)
    
    # OpenDate: Must be >= Customer's JoinDate
    # Generate a date between customer's join date and today
    open_date = fake.date_between(start_date=customer_join_date, end_date='today')
    
    # Status with weights
    status = np.random.choice(account_statuses, p=account_status_weights)
    
    # AccountClosedDate: Only if status is 'Closed', must be >= OpenDate
    if status == 'Closed':
        closed_date = fake.date_between(start_date=open_date, end_date='today')
    else:
        closed_date = pd.NaT
    
    accounts_data.append({
        'AccountID': account_id,
        'CustomerID': customer_id,
        'BranchID': branch_id,
        'AccountType': account_type,
        'Balance': balance,
        'OpenDate': open_date,
        'Status': status,
        'AccountClosedDate': closed_date
    })

df_accounts = pd.DataFrame(accounts_data)

# Apply dirty data: 2% of Balances should be NaN
nan_indices = np.random.choice(df_accounts.index, size=int(len(df_accounts) * 0.02), replace=False)
df_accounts.loc[nan_indices, 'Balance'] = np.nan

print(f"✓ Generated {len(df_accounts)} account records")
print(f"  Sample: {df_accounts.head(1).to_dict('records')}")

# Get only ACTIVE accounts for transactions
active_accounts = df_accounts[df_accounts['Status'] == 'Active'].copy()
print(f"  Active accounts available for transactions: {len(active_accounts)}")

# ============================================================================
# 4. TRANSACTIONS DATAFRAME (200,000 rows)
# ============================================================================
print("\n[STEP 4/5] Generating Transactions DataFrame...")
print("  (This will take a moment for 200,000 rows...)")

transaction_modes = ['UPI', 'IMPS', 'NEFT', 'RTGS', 'Debit Card', 'Cheque', 'Cash Withdrawal']
merchant_categories = {
    'tier1': ['Groceries', 'Dining', 'Entertainment', 'Utilities', 'E-commerce'],
    'tier2': ['Rent', 'Utilities', 'Medical', 'Travel', 'E-commerce'],
    'tier3': ['Real Estate', 'Business', 'Vehicle', 'Investments']
}

transactions_data = []
active_account_ids = active_accounts['AccountID'].values
active_account_dates = dict(zip(active_accounts['AccountID'], active_accounts['OpenDate']))

# Precompute tier allocation
tier_allocation = np.random.choice(['tier1', 'tier2', 'tier3'], 
                                    size=200000, 
                                    p=[0.85, 0.13, 0.02])

for i in range(1, 200001):
    transaction_id = f"T{i:07d}"
    
    # Pick valid sender account from ACTIVE accounts only
    sender_account_id = random.choice(active_account_ids)
    sender_open_date = active_account_dates[sender_account_id]
    
    # Determine if internal or external transfer (50/50)
    is_internal_transfer = random.choice([0, 1])
    
    if is_internal_transfer == 1:
        # Internal: Receiver must be a valid account, ExternalEntity = NaN
        receiver_account_id = random.choice(active_account_ids)
        external_entity = np.nan
    else:
        # External: Receiver = NaN, pick a bank name
        receiver_account_id = np.nan
        external_entity = random.choice(['HDFC Bank', 'ICICI Bank', 'Axis Bank', 'Kotak Bank'])
    
    # Tier-based logic for amounts and modes
    tier = tier_allocation[i - 1]
    
    if tier == 'tier1':
        # Small amounts: 10 to 5000
        amount = random.uniform(10, 5000)
        mode = np.random.choice(['UPI', 'Debit Card', 'Cash Withdrawal'], p=[0.92, 0.06, 0.02])
        merchant = random.choice(merchant_categories['tier1'])
    elif tier == 'tier2':
        # Medium amounts: 5000 to 50000
        amount = random.uniform(5000, 50000)
        mode = np.random.choice(['UPI', 'IMPS', 'NEFT', 'Cheque'], p=[0.55, 0.25, 0.15, 0.05])
        merchant = random.choice(merchant_categories['tier2'])
    else:  # tier3
        # Massive amounts: 50k to 15L
        amount = random.uniform(50000, 1500000)
        mode = np.random.choice(['RTGS', 'NEFT', 'Cheque'], p=[0.70, 0.20, 0.10])
        merchant = random.choice(merchant_categories['tier3'])
    
    # Dirty data: 0.5% negative amounts, 0.5% exactly 0.00
    rand_dirty = random.random()
    if rand_dirty < 0.005:
        amount = -abs(amount)
    elif rand_dirty < 0.010:
        amount = 0.00
    
    # Transaction Date: Must be >= OpenDate of sender account
    # 20% of transactions should be on 1st-5th of month (salary/rent spike)
    if random.random() < 0.20:
        # Force date to 1st-5th of month
        base_date = fake.date_between(start_date=sender_open_date, end_date='today')
        day_of_month = random.randint(1, 5)
        year, month = base_date.year, base_date.month
        # Ensure valid date (some months have fewer days)
        from datetime import date as date_class
        try:
            transaction_date = date_class(year, month, day_of_month)
            if transaction_date < sender_open_date:
                transaction_date = sender_open_date
        except ValueError:
            # Handle month boundaries
            transaction_date = fake.date_between(start_date=sender_open_date, end_date='today')
    else:
        # Random date >= open date
        transaction_date = fake.date_between(start_date=sender_open_date, end_date='today')
    
    # Transaction Type: Credit or Debit
    transaction_type = random.choice(['Credit', 'Debit'])
    
    # Transaction Status: Success 90%, Failed 8%, Pending 2%
    status = np.random.choice(['Success', 'Failed', 'Pending'], p=[0.90, 0.08, 0.02])
    
    # Fraud Detection: 5% if Amount > 200k AND Mode == IMPS, else 0
    if amount > 200000 and mode == 'IMPS':
        is_flagged_fraud = 1 if random.random() < 0.05 else 0
    else:
        is_flagged_fraud = 0
    
    transactions_data.append({
        'TransactionID': transaction_id,
        'SenderAccountID': sender_account_id,
        'ReceiverAccountID': receiver_account_id,
        'IsInternalTransfer': is_internal_transfer,
        'ExternalEntity': external_entity,
        'TransactionDate': transaction_date,
        'TransactionMode': mode,
        'TransactionType': transaction_type,
        'Amount': round(amount, 2),
        'Status': status,
        'MerchantCategory': merchant,
        'IsFlaggedFraud': is_flagged_fraud
    })
    
    # Print progress every 50k rows
    if i % 50000 == 0:
        print(f"  ✓ Generated {i:,} transactions...")

df_transactions = pd.DataFrame(transactions_data)

print(f"✓ Generated {len(df_transactions)} transaction records")
print(f"  Sample: {df_transactions.head(1).to_dict('records')}")

# ============================================================================
# 5. FINAL EXPORT TO CSVs
# ============================================================================
print("\n[STEP 5/5] Exporting DataFrames to CSV files...")

try:
    df_branches.to_csv('Branches.csv', index=False)
    print(f"✓ Exported Branches.csv ({len(df_branches)} rows)")
except Exception as e:
    print(f"✗ Error exporting Branches.csv: {e}")

try:
    df_customers.to_csv('Customers.csv', index=False)
    print(f"✓ Exported Customers.csv ({len(df_customers)} rows)")
except Exception as e:
    print(f"✗ Error exporting Customers.csv: {e}")

try:
    df_accounts.to_csv('Accounts.csv', index=False)
    print(f"✓ Exported Accounts.csv ({len(df_accounts)} rows)")
except Exception as e:
    print(f"✗ Error exporting Accounts.csv: {e}")

try:
    df_transactions.to_csv('Transactions.csv', index=False)
    print(f"✓ Exported Transactions.csv ({len(df_transactions)} rows)")
except Exception as e:
    print(f"✗ Error exporting Transactions.csv: {e}")

# ============================================================================
# 6. FINAL SUMMARY AND DATA QUALITY CHECKS
# ============================================================================
print("\n" + "=" * 80)
print("DATASET GENERATION COMPLETE - SUMMARY STATISTICS")
print("=" * 80)

print("\n📊 BRANCHES")
print(f"  Total Records: {len(df_branches)}")
print(f"  Dirty Cities (lowercase/uppercase): {df_branches[~df_branches['City'].isin(cities_list)].shape[0]}")

print("\n👥 CUSTOMERS")
print(f"  Total Records: {len(df_customers)} (including {50} duplicates)")
print(f"  Unique Customers: {df_customers['CustomerID'].nunique()}")
print(f"  Missing Phones: {df_customers['Phone'].isna().sum()}")
print(f"  Invalid Email Format: {df_customers[~df_customers['Email'].str.contains('@', na=False)].shape[0]}")
print(f"  KYC Status Distribution:")
print(f"    - Approved: {(df_customers['KYCStatus'] == 'Approved').sum()}")
print(f"    - Pending: {(df_customers['KYCStatus'] == 'Pending').sum()}")
print(f"    - Rejected: {(df_customers['KYCStatus'] == 'Rejected').sum()}")

print("\n🏦 ACCOUNTS")
print(f"  Total Records: {len(df_accounts)}")
print(f"  Missing Balances (Dirty Data): {df_accounts['Balance'].isna().sum()}")
print(f"  Status Distribution:")
print(f"    - Active: {(df_accounts['Status'] == 'Active').sum()}")
print(f"    - Dormant: {(df_accounts['Status'] == 'Dormant').sum()}")
print(f"    - Closed: {(df_accounts['Status'] == 'Closed').sum()}")
print(f"  Account Type Distribution:")
print(f"    - Savings: {(df_accounts['AccountType'] == 'Savings').sum()}")
print(f"    - Current: {(df_accounts['AccountType'] == 'Current').sum()}")
print(f"    - Salary: {(df_accounts['AccountType'] == 'Salary').sum()}")

print("\n💳 TRANSACTIONS")
print(f"  Total Records: {len(df_transactions)}")
print(f"  Internal Transfers: {(df_transactions['IsInternalTransfer'] == 1).sum()}")
print(f"  External Transfers: {(df_transactions['IsInternalTransfer'] == 0).sum()}")
print(f"  Negative Amounts (Dirty Data): {(df_transactions['Amount'] < 0).sum()}")
print(f"  Zero Amounts (Dirty Data): {(df_transactions['Amount'] == 0.00).sum()}")
print(f"  Flagged as Fraud: {(df_transactions['IsFlaggedFraud'] == 1).sum()}")
print(f"  Transaction Mode Distribution:")
for mode in df_transactions['TransactionMode'].unique():
    count = (df_transactions['TransactionMode'] == mode).sum()
    pct = (count / len(df_transactions)) * 100
    print(f"    - {mode}: {count:,} ({pct:.2f}%)")
print(f"  Transaction Status Distribution:")
for status in df_transactions['Status'].unique():
    count = (df_transactions['Status'] == status).sum()
    pct = (count / len(df_transactions)) * 100
    print(f"    - {status}: {count:,} ({pct:.2f}%)")

print("\n" + "=" * 80)
print("✅ Dataset generation and export completed successfully!")
print("=" * 80)
