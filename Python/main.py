import pandas as pd

# 1. LOAD DATA

df = pd.read_csv("upi_transactions_dataset.csv")

# 2. BASIC CHECKS

print("Initial Data Info:")
print(df.info())
print("\nMissing Values:\n", df.isnull().sum())

# 3. DATA CLEANING

# Convert to datetime 

df['transaction_time'] = pd.to_datetime(df['transaction_time'])

# Remove duplicates

df = df.drop_duplicates()

# Standardize text columns

df['city'] = df['city'].str.strip()
df['merchant'] = df['merchant'].str.strip()
df['status'] = df['status'].str.strip()

# 4. FEATURE ENGINEERING


# Time-based features

df['day'] = df['transaction_time'].dt.day_name()
df['month'] = df['transaction_time'].dt.month
df['is_weekend'] = df['day'].isin(['Saturday', 'Sunday'])

# Transaction amount category

df['amount_category'] = pd.cut(
    df['amount'],
    bins=[0, 500, 2000, 5000, 100000],
    labels=['Low', 'Medium', 'High', 'Very High']
)

# Convert to category type 

df['amount_category'] = df['amount_category'].astype('category')

# 5. ADVANCED FRAUD SCORING SYSTEM


def fraud_score(row):
    score = 0
    
    # High transaction amount

    if row['amount'] > 5000:
        score += 2
        
    # Late night transactions

    if row['hour'] < 5:
        score += 2
        
    # Failed transactions

    if row['status'] == 'Failed':
        score += 1
        
    return score

# Apply fraud scoring

df['fraud_score'] = df.apply(fraud_score, axis=1)

# Risk classification

df['risk_level'] = df['fraud_score'].apply(lambda x: 
    'High Risk' if x >= 4 else 
    'Medium Risk' if x >= 2 else 
    'Low Risk'
)

# 6. ADVANCED USER BEHAVIOR FEATURE


# Transactions per user

txn_per_user = df.groupby('user_id')['transaction_id'].count()
df['txn_count_user'] = df['user_id'].map(txn_per_user)

# 7. FINAL VALIDATION


print("\nFinal Data Info:")
print(df.info())

print("\nRisk Level Distribution:")
print(df['risk_level'].value_counts())

print("\nSample Data:")
print(df.head())

# 8. SAVE CLEANED DATA


df.to_csv("cleaned_upi_dataset.csv", index=False)

print("\n Cleaned dataset saved as 'cleaned_upi_data.csv'")