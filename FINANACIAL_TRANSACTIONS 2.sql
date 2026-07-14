-- 1. Total Amount per Customer 
SELECT Customer_ID, SUM(Amount) AS Total_Amount 
FROM financial_transactions
GROUP BY Customer_ID;

-- 2. FAILED TRANSACTIONS 
SELECT * FROM financial_transactions
WHERE Transaction_Status = 'Failed';

-- 3. TOP 10 HIGEST TRANSACTIONS 
SELECT * FROM financial_transactions
ORDER BY Amount DESC 
LIMIT 10;

-- 4. AVG AMOUNT BY ACCOUNT TYPE 
SELECT Account_Type, AVG(Amount) AS Avg_Amount 
FROM financial_transactions
GROUP BY Account_type;

-- 5. TRANSACTONS BY MERCHANT CATEGORY 
SELECT Merchant_Category, COUNT(*) AS Total_Transactions 
FROM financial_transactions
GROUP BY Merchant_Category;

-- 6. FRAUD TRANSACTIONS
-- REALITY CHECK 
-- ALL VALUES = "NO" DATASET IS WEAK HERE. 
SELECT * FROM financial_transactions
WHERE Is_Fraud = 'Yes';

