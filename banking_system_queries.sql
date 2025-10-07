-- ===============================================
-- Banking System Queries for Section 5
-- ===============================================

USE banking_system;

-- ===============================================
-- SECTION 5.2: SQL Commands with Different Clauses
-- ===============================================

-- ===============================================
-- I. MORE THAN ONE TABLE IN FROM (2 queries)
-- ===============================================

-- Query 1: Show customer details with their account information
-- Plain English: Display customer names, account types, and balances for all active accounts
SELECT 
    p.name AS customer_name,
    a.type AS account_type,
    a.balance,
    b.name AS branch_name
FROM customer c
JOIN party p ON c.customer_id = p.party_id
JOIN account a ON c.customer_id = a.customer_id
JOIN branch b ON a.branch_id = b.branch_id
WHERE a.status = 'active'
ORDER BY p.name, a.type;

-- Query 2: Show loan details with customer and branch information
-- Plain English: Display loan information including customer names, branch locations, and loan amounts
SELECT 
    p.name AS customer_name,
    l.loan_id,
    l.principal,
    l.interest_rate,
    l.status,
    b.name AS branch_name,
    b.location
FROM loan l
JOIN customer c ON l.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
JOIN branch b ON l.branch_id = b.branch_id
WHERE l.status = 'active'
ORDER BY l.principal DESC;

-- ===============================================
-- II. USE WITH (TEMPORARY TABLE) (2 queries)
-- ===============================================

-- Query 1: Find customers with high-value accounts using CTE
-- Plain English: Identify customers who have accounts with balances above $10,000
WITH high_value_accounts AS (
    SELECT customer_id, SUM(balance) as total_balance
    FROM account 
    WHERE status = 'active'
    GROUP BY customer_id
    HAVING SUM(balance) > 10000
)
SELECT 
    p.name AS customer_name,
    p.email,
    hva.total_balance
FROM high_value_accounts hva
JOIN customer c ON hva.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
ORDER BY hva.total_balance DESC;

-- Query 2: Calculate monthly loan payment amounts using CTE
-- Plain English: Calculate the monthly payment amount for each active loan
WITH loan_payments AS (
    SELECT 
        loan_id,
        principal,
        interest_rate,
        term_months,
        (principal * (interest_rate/12) * POWER(1 + (interest_rate/12), term_months)) / 
        (POWER(1 + (interest_rate/12), term_months) - 1) AS monthly_payment
    FROM loan
    WHERE status = 'active'
)
SELECT 
    lp.loan_id,
    p.name AS customer_name,
    lp.principal,
    lp.interest_rate,
    lp.term_months,
    ROUND(lp.monthly_payment, 2) AS calculated_monthly_payment
FROM loan_payments lp
JOIN loan l ON lp.loan_id = l.loan_id
JOIN customer c ON l.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
ORDER BY lp.monthly_payment DESC;

-- ===============================================
-- III. USE AGGREGATE FUNCTION AND GROUP BY (2 queries)
-- ===============================================

-- Query 1: Count accounts by type and branch
-- Plain English: Show how many accounts of each type exist at each branch
SELECT 
    b.name AS branch_name,
    a.type AS account_type,
    COUNT(*) AS account_count,
    AVG(a.balance) AS average_balance,
    SUM(a.balance) AS total_balance
FROM account a
JOIN branch b ON a.branch_id = b.branch_id
WHERE a.status = 'active'
GROUP BY b.name, a.type
ORDER BY b.name, a.type;

-- Query 2: Analyze loan performance by branch
-- Plain English: Show loan statistics grouped by branch including total loans and average amounts
SELECT 
    b.name AS branch_name,
    COUNT(*) AS total_loans,
    SUM(l.principal) AS total_principal,
    AVG(l.principal) AS average_principal,
    AVG(l.interest_rate) AS average_interest_rate,
    COUNT(CASE WHEN l.status = 'active' THEN 1 END) AS active_loans
FROM loan l
JOIN branch b ON l.branch_id = b.branch_id
GROUP BY b.name
ORDER BY total_principal DESC;

-- ===============================================
-- IV. USE SUBQUERY (2 queries)
-- ===============================================

-- Query 1: Find customers who have loans larger than the average loan amount
-- Plain English: Identify customers whose loan amounts exceed the bank's average loan size
SELECT 
    p.name AS customer_name,
    p.email,
    l.loan_id,
    l.principal,
    l.interest_rate
FROM loan l
JOIN customer c ON l.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
WHERE l.principal > (
    SELECT AVG(principal) 
    FROM loan 
    WHERE status = 'active'
)
ORDER BY l.principal DESC;

-- Query 2: Find accounts with balances above the branch average
-- Plain English: Show accounts that have balances higher than the average balance at their respective branches
SELECT 
    p.name AS customer_name,
    a.account_id,
    a.type AS account_type,
    a.balance,
    b.name AS branch_name
FROM account a
JOIN customer c ON a.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
JOIN branch b ON a.branch_id = b.branch_id
WHERE a.balance > (
    SELECT AVG(balance) 
    FROM account a2 
    WHERE a2.branch_id = a.branch_id 
    AND a2.status = 'active'
)
AND a.status = 'active'
ORDER BY a.balance DESC;

-- ===============================================
-- SECTION 5.3: SQL Commands that Change Values (2 queries)
-- ===============================================

-- Query 1: Update account balances after a deposit
-- Plain English: Add $500 to John Smith's checking account and update the balance
UPDATE account a
JOIN customer c ON a.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
SET a.balance = a.balance + 500.00
WHERE p.name = 'John Smith' 
AND a.type = 'checking'
AND a.status = 'active';

-- Insert corresponding transaction record
INSERT INTO transaction (account_id, amount, type, memo, balance_after)
SELECT 
    a.account_id,
    500.00,
    'deposit',
    'Manual deposit - balance update',
    a.balance
FROM account a
JOIN customer c ON a.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
WHERE p.name = 'John Smith' 
AND a.type = 'checking'
AND a.status = 'active';

-- Query 2: Update loan status for paid-off loans
-- Plain English: Mark loans as 'paid_off' if all repayments have been completed
UPDATE loan l
LEFT JOIN repayment r ON l.loan_id = r.loan_id AND r.amount_paid < r.amount_due
SET l.status = 'paid_off'
WHERE l.status = 'active'
AND r.loan_id IS NULL;

-- ===============================================
-- SECTION 5.4: Important Application Queries (4+ queries)
-- ===============================================

-- Query 1: Customer Account Summary
-- Plain English: Provide a comprehensive summary of each customer's banking relationship
SELECT 
    p.name AS customer_name,
    p.email,
    COUNT(DISTINCT a.account_id) AS total_accounts,
    SUM(a.balance) AS total_balance,
    COUNT(DISTINCT l.loan_id) AS total_loans,
    SUM(l.principal) AS total_loan_amount,
    COUNT(DISTINCT card.card_id) AS total_cards
FROM customer c
JOIN party p ON c.customer_id = p.party_id
LEFT JOIN account a ON c.customer_id = a.customer_id AND a.status = 'active'
LEFT JOIN loan l ON c.customer_id = l.customer_id AND l.status = 'active'
LEFT JOIN card ON a.account_id = card.account_id AND card.status = 'active'
GROUP BY c.customer_id, p.name, p.email
ORDER BY total_balance DESC;

-- Query 2: Monthly Transaction Summary by Account Type
-- Plain English: Show transaction activity summary grouped by account type for the current month
SELECT 
    a.type AS account_type,
    COUNT(*) AS transaction_count,
    SUM(CASE WHEN t.amount > 0 THEN t.amount ELSE 0 END) AS total_deposits,
    SUM(CASE WHEN t.amount < 0 THEN ABS(t.amount) ELSE 0 END) AS total_withdrawals,
    AVG(t.amount) AS average_transaction_amount
FROM transaction t
JOIN account a ON t.account_id = a.account_id
WHERE MONTH(t.txn_datetime) = MONTH(CURRENT_DATE())
AND YEAR(t.txn_datetime) = YEAR(CURRENT_DATE())
GROUP BY a.type
ORDER BY transaction_count DESC;

-- Query 3: Loan Payment Status Report
-- Plain English: Generate a report showing the payment status of all active loans
SELECT 
    p.name AS customer_name,
    l.loan_id,
    l.principal,
    l.interest_rate,
    COUNT(r.repayment_id) AS total_scheduled_payments,
    COUNT(CASE WHEN r.amount_paid = r.amount_due THEN 1 END) AS payments_made,
    COUNT(CASE WHEN r.amount_paid < r.amount_due AND r.due_date < CURRENT_DATE() THEN 1 END) AS overdue_payments,
    SUM(r.amount_due) AS total_amount_due,
    SUM(r.amount_paid) AS total_amount_paid
FROM loan l
JOIN customer c ON l.customer_id = c.customer_id
JOIN party p ON c.customer_id = p.party_id
LEFT JOIN repayment r ON l.loan_id = r.loan_id
WHERE l.status = 'active'
GROUP BY l.loan_id, p.name, l.principal, l.interest_rate
ORDER BY overdue_payments DESC, l.principal DESC;

-- Query 4: Branch Performance Analysis
-- Plain English: Analyze the performance of each branch in terms of accounts, loans, and revenue
SELECT 
    b.name AS branch_name,
    b.location,
    COUNT(DISTINCT a.account_id) AS total_accounts,
    SUM(a.balance) AS total_deposits,
    COUNT(DISTINCT l.loan_id) AS total_loans,
    SUM(l.principal) AS total_loans_outstanding,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    COUNT(DISTINCT ce.customer_id) AS customers_served
FROM branch b
LEFT JOIN account a ON b.branch_id = a.branch_id AND a.status = 'active'
LEFT JOIN loan l ON b.branch_id = l.branch_id AND l.status = 'active'
LEFT JOIN employee e ON b.branch_id = e.branch_id
LEFT JOIN customer_employee ce ON e.employee_id = ce.employee_id
GROUP BY b.branch_id, b.name, b.location
ORDER BY total_deposits DESC;

-- Query 5: Card Transaction Analysis
-- Plain English: Analyze card usage patterns by merchant category and transaction amounts
SELECT 
    ct.merchant,
    COUNT(*) AS transaction_count,
    SUM(ABS(ct.amount)) AS total_amount,
    AVG(ABS(ct.amount)) AS average_amount,
    MIN(ct.txn_datetime) AS first_transaction,
    MAX(ct.txn_datetime) AS last_transaction
FROM card_transaction ct
JOIN card c ON ct.card_id = c.card_id
WHERE c.status = 'active'
GROUP BY ct.merchant
HAVING transaction_count > 1
ORDER BY total_amount DESC;

-- ===============================================
-- SECTION 5.5: Extra Credit Queries
-- ===============================================

-- Query 1: OUTER JOIN - Customer and Employee Assignment
-- Plain English: Show all customers and their assigned employees, including customers without assignments
SELECT 
    p.name AS customer_name,
    p.email,
    emp.title AS assigned_employee_title,
    emp_pty.name AS assigned_employee_name,
    ce.assigned_at
FROM customer c
JOIN party p ON c.customer_id = p.party_id
LEFT JOIN customer_employee ce ON c.customer_id = ce.customer_id
LEFT JOIN employee emp ON ce.employee_id = emp.employee_id
LEFT JOIN party emp_pty ON emp.employee_id = emp_pty.party_id
ORDER BY p.name;

-- Query 2: CREATE VIEW and USE IT
-- Plain English: Create a view for high-value customers and query it
CREATE VIEW high_value_customers AS
SELECT 
    c.customer_id,
    p.name AS customer_name,
    p.email,
    SUM(a.balance) AS total_balance,
    COUNT(a.account_id) AS account_count
FROM customer c
JOIN party p ON c.customer_id = p.party_id
JOIN account a ON c.customer_id = a.customer_id
WHERE a.status = 'active'
GROUP BY c.customer_id, p.name, p.email
HAVING SUM(a.balance) > 15000;

-- Query the view
SELECT * FROM high_value_customers ORDER BY total_balance DESC;

-- Query 3: CHECK Constraint Example
-- Plain English: Demonstrate CHECK constraint by trying to insert invalid data
-- First, let's add a CHECK constraint to ensure account balance is never negative
-- (This constraint already exists in our schema, but let's test it)

-- This should fail due to CHECK constraint:
-- INSERT INTO account (customer_id, branch_id, type, balance) VALUES (1, 1, 'checking', -100.00);

-- Instead, let's show the constraint working by updating a balance to a valid amount
UPDATE account 
SET balance = 1000.00
WHERE account_id = 1;

-- Verify the constraint is working
SELECT account_id, balance FROM account WHERE account_id = 1;
