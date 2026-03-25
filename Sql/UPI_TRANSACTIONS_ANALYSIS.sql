USE startersql
-- UPI TRANSACTION ANALYSIS

-- 1. CHECK DATA
SELECT COUNT(*) AS total_rows FROM transactions;

SELECT * FROM transactions LIMIT 10;

-- 2. BUSINESS OVERVIEW
SELECT 
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount),2) AS total_value,
    ROUND(AVG(amount),2) AS avg_transaction_value
FROM transactions;

-- 3. SUCCESS vs FAILURE RATE
SELECT 
    status,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM transactions
GROUP BY status;

-- 4. PEAK TRANSACTION HOURS
SELECT 
    hour,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY hour
ORDER BY total_transactions DESC;

-- 5. WEEKEND vs WEEKDAY
SELECT 
    is_weekend,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount),2) AS avg_amount
FROM transactions
GROUP BY is_weekend;

-- 6. TOP USERS
SELECT 
    user_id,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY user_id
ORDER BY total_transactions DESC
LIMIT 10;

-- 7. FRAUD DISTRIBUTION
SELECT 
    fraud_flag,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY fraud_flag;

-- 8. FRAUD BY HOUR
SELECT 
    hour,
    COUNT(*) AS fraud_cases
FROM transactions
WHERE fraud_flag = 1
GROUP BY hour
ORDER BY fraud_cases DESC;

-- 9. FRAUD BY CITY
SELECT 
    city,
    COUNT(*) AS fraud_cases
FROM transactions
WHERE fraud_flag = 1
GROUP BY city
ORDER BY fraud_cases DESC;

-- 10. RISK LEVEL DISTRIBUTION
SELECT 
    risk_level,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY risk_level;

-- 11. REVENUE vs RISK
SELECT 
    risk_level,
    COUNT(*) AS transactions,
    ROUND(SUM(amount),2) AS total_value,
    ROUND(AVG(amount),2) AS avg_value
FROM transactions
GROUP BY risk_level;

-- 12. HIGH-RISK TRANSACTIONS
SELECT *
FROM transactions
WHERE risk_level = 'High Risk'
LIMIT 20;

-- 13. SUSPICIOUS USERS
SELECT 
    user_id,
    COUNT(*) AS total_txn,
    SUM(CASE WHEN risk_level = 'High Risk' THEN 1 ELSE 0 END) AS high_risk_txn
FROM transactions
GROUP BY user_id
HAVING high_risk_txn > 3
ORDER BY high_risk_txn DESC;

-- 14. AMOUNT CATEGORY ANALYSIS
SELECT 
    amount_category,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY amount_category
ORDER BY total_transactions DESC;

-- 15. WEEKEND FRAUD ANALYSIS
SELECT 
    is_weekend,
    COUNT(*) AS fraud_cases
FROM transactions
WHERE fraud_flag = 1
GROUP BY is_weekend;


