CREATE DATABASE financial_transactions;

USE financial_transactions;

CREATE TABLE financial_transactions (
    Transaction_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Method VARCHAR(20),
    Status VARCHAR(20)
);

INSERT INTO financial_transactions
(Transaction_ID, Customer_ID, Amount, Payment_Method, Status)
VALUES
(1, 101, 5000.00, 'UPI', 'Completed'),
(2, 102, 2500.00, 'Cash', 'Pending'),
(3, 103, 1200.50, 'Card', 'Completed'),
(4, 104, 8000.00, 'Net Banking', 'Failed'),
(5, 105, 3500.75, 'UPI', 'Completed'),
(6, 106, 1500.00, 'Cash', 'Pending'),
(7, 107, 6200.00, 'Card', 'Completed'),
(8, 108, 4200.00, 'UPI', 'Failed'),
(9, 109, 9100.00, 'Net Banking', 'Completed'),
(10, 110, 2700.00, 'Cash', 'Pending');

SELECT * FROM financial_transactions;

-- Q2 - Show only transaction_id and amount column?
SELECT transaction_id, amount FROM financial_transactions;

-- Q3 - Display customer_id and payment_method?
SELECT customer_id, payment_method FROM financial_transactions;

-- Q4 - Show unique paymenrt_method values?
SELECT DISTINCT (payment_method) FROM financial_transactions;

-- Q5 - Dispaly unique status value?
SELECT DISTINCT (status) FROM financial_transactions;

-- Q6 - Show first 10 records from the table?
SELECT * FROM financial_transactions LIMIT 10;

-- Q8 - Show all transactions sorted by amount (higest first)?
SELECT *FROM financial_transactions
ORDER BY Amount DESC;

-- Q9 - Display all records sorted by amount  (ASENDING)?
SELECT * FROM financial_transactions
ORDER BY amount ASC;

-- 	Q10 - Show transaction_id, Status sorted by status?
SELECT transaction_id, Status FROM financial_transactions
ORDER BY Status;

-- Q11 - Find all trasactions where amount >8000?
SELECT * FROM financial_transactions
WHERE amount > 8000;

-- Q12 - Show transactions where amount<2000?
SELECT * FROM financial_transactions
WHERE amount < 2000;

-- Q13 - Get all transactions where paymenr_method = 'Completed'?
SELECT * FROM financial_transactions
WHERE paymnet_method = 'Completed';

-- Q14 - Find transactions where status is 'pending'?
SELECT * FROM financial_transactions
WHERE Status = 'pending';

-- Q15 - Find transactions where amount is betweeen 3000 and 7000?
SELECT * FROM financial_transactions
WHERE Amount BETWEEN 3000 AND 7000;

-- Q16 - Get transactions where amount is not equal to 5000?
SELECT * FROM financial_transactions
WHERE Amount != 5000;

-- Q17 - Show transactions where payment_method is not delivered?
SELECT * FROM financial_transactions
WHERE payment_method != 'Delivered';

-- Q18 - Find transactions where payment_method is either 'A' or 'B'?
SELECT * FROM financial_transactions
WHERE payment_method = 'A' or payment_method = 'B';

-- Q19 - Display transations where status starts with 'C'?
SELECT * FROM financial_transactions
WHERE Status LIKE 'C%';

-- Q20 - Show transactions where payment_method ends with 'D'?
SELECT * FROM financial_transactions
WHERE payment_method LIKE '%D';

-- Q21 - Find transactions where amount > 8000 and Status = 'COMPLETED'?
SELECT * FROM financial_transactions
WHERE Amount > 8000 AND Status = 'COMPLETED';

-- Q22 - Show transactions where amount < 3000 and payment_method = 'B'?
SELECT * FROM financial_transactions
WHERE Amount < 3000 and payment_method = 'B';

-- Q23 - Get transactions where payment_method = 'A' OR 'B' ?
SELECT * FROM financial_transactions
WHERE payment_method = 'A' OR 'B';

-- Q24 - Show transactions where status = pending OR amount > 9000? 
SELECT * FROM financial_transactions
WHERE Status = 'Pending' OR 'Amount' > 9000;

-- Q25 - Find transactions where amount > 7000 and payment_mehtod = 'COMPLETED'?
SELECT * FROM financial_transactions
WHERE Amount > 7000 AND payment_method = 'COMPLETED';

-- Q26 - Show transactions where status is not 'COMPLETED'?
SELECT * FROM financial_transactions
WHERE Status != 'COMPLETED';

-- Q27 - Get transactions where NOT payment_method = 'Pendind'?
SELECT * FROM financial_transactions
WHERE NOT payment_method = 'Pending';

-- Q 28 - Find transactions where amount between 4000 and 9000 AND status = 'Delivered'?
SELECT * FROM financial_transactions
WHERE (AMOUNT BETWEEN 4000 AND 9000) AND (Status = 'Delivered');

-- Q29 - Show transactions where payment_method starts with 'C' and Amount > 5000?
SELECT * FROM financial_transactions
WHERE payment_method LIKE 'C%' AND Amount > 5000;

-- Q30 - Get transactions where (Amount > 8000 OR Status = 'Pending') AND Payment_Method = 'Delivered'
SELECT * FROM financial_transactions
WHERE (Amount > 8000 OR Status = 'Pending') AND payment_method = 'Delivered';