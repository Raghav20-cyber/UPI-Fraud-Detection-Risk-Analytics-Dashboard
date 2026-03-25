# UPI Fraud Detection & Risk Analytics (SQL + Python + Power BI)

# Overview
This project presents an end-to-end data analytics solution to analyze UPI transactions and detect fraud patterns. Using Python, SQL, and Power BI, the dashboard provides insights into transaction performance, risk levels, and suspicious activity, enabling data-driven decision-making.

# Dashboard Preview  

### Executive Overview  
<img width="1312" height="784" alt= " ExecutiveOverview" src="Screenshots/Overview.png" />

### Fraud Intelligence  
<img width="1312" height="784" alt="Fraud Intelligence" src="Screenshots/Fraud_analysis.png" />

# Project Highlights
- End-to-end analytics solution using Python, SQL, and Power BI  
- Designed fraud detection logic based on transaction patterns  
- Identified high-risk transactions using time, amount, and location  
- Delivered actionable business recommendations  

# Problem Statement
With the rapid growth of digital payments through UPI, the risk of fraudulent transactions has increased significantly. Financial platforms need a way to:
- Monitor transaction success and failure rates
- Identify high-risk and potentially fraudulent transactions
- Detect patterns based on transaction behavior (time, location, amount)
- Take proactive actions to minimize fraud risk.

# Solution
Developed an end-to-end data analytics solution to analyze UPI transactions and detect fraud patterns.
The solution combines:
- Python for data cleaning and preprocessing
- SQL for data analysis and querying
- Power BI for building interactive dashboards and visual insights.

# Execution Approach
1. Data Collection & Preparation (Python)
- Cleaned raw transaction data using Pandas
- Handled missing and inconsistent values
- Standardized formats for analysis.

# Sample Analysis  

# SQL Query Example  
```sql
SELECT city, COUNT(*) AS fraud_cases
FROM transactions
WHERE risk_level = 'High'
GROUP BY city
ORDER BY fraud_cases DESC;
```

# Python Logic (Fraud Score Simulation)
```
df['fraud_score'] = (
    (df['amount'] > 5000)*2 +
    (df['hour'] >= 22)*1 +
    (df['transaction_frequency'] > 3)*2
)
```

# 2. Data Analysis (SQL)
- Calculated key metrics like success rate and failure rate
- Identified high-risk transactions based on patterns
- Aggregated data by city, time, and transaction amount.

3. Data Visualization (Power BI)
- Designed interactive dashboards for business users
- Created KPIs: Total Transactions, Total Value, Avg Transaction, Fraud %
- Built filters for dynamic analysis (city, risk level, time)

# Key Features
1. Executive Dashboard
- Transaction volume and value overview
- Success rate tracking
- Transactions by hour and city.
  
2. Fraud Intelligence Dashboard
- Fraud transactions by city
- Risk segmentation (Low, Medium, High)
- Fraud trend over time
- Transaction amount vs fraud score analysis
- High-risk user identification.

# Key Insights
1. Fraud risk increases significantly during late-night hours
2. High-value transactions show a higher probability of fraud
3. Certain cities consistently report higher fraud activity
4. Repeated high-risk transactions indicate suspicious user behavior patterns

# Business Recommendations
1. Implement OTP verification for high-value transactions
2. Monitor and flag users with repeated high-risk activity
3. Strengthen fraud detection mechanisms in high-risk cities
4. Introduce real-time alerts for suspicious transaction patterns.

# Tools & Technologies
- Python (Pandas) – Data cleaning & preprocessing
- SQL – Data querying & analysis
- Power BI – Data visualization & dashboarding
- DAX – KPI calculations and measures.

# Learnings
1. Built an end-to-end analytics pipeline from raw data to insights
2. Applied SQL for real-world analytical queries
3. Used Python for efficient data preprocessing
4. Developed business-focused dashboards for decision-making.
