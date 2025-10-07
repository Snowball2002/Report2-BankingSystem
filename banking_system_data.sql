-- ===============================================
-- Banking System Sample Data
-- ===============================================

USE banking_system;

-- ===============================================
-- 1. INSERT BRANCHES
-- ===============================================
INSERT INTO branch (name, location) VALUES
('Main Branch', '123 Main Street, Boca Raton, FL 33431'),
('Downtown Branch', '456 Downtown Ave, Boca Raton, FL 33432'),
('University Branch', '789 FAU Blvd, Boca Raton, FL 33433'),
('West Branch', '321 West Palm Ave, West Palm Beach, FL 33401'),
('East Branch', '654 East Coast Dr, Delray Beach, FL 33444');

-- ===============================================
-- 2. INSERT PARTIES (Super Entity)
-- ===============================================
INSERT INTO party (name, email, phone, address) VALUES
-- Customers
('John Smith', 'john.smith@email.com', '555-0101', '100 Oak Street, Boca Raton, FL'),
('Sarah Johnson', 'sarah.johnson@email.com', '555-0102', '200 Pine Avenue, Boca Raton, FL'),
('Mike Davis', 'mike.davis@email.com', '555-0103', '300 Elm Drive, Delray Beach, FL'),
('Lisa Wilson', 'lisa.wilson@email.com', '555-0104', '400 Maple Lane, West Palm Beach, FL'),
('Robert Brown', 'robert.brown@email.com', '555-0105', '500 Cedar Court, Boca Raton, FL'),
('Emily Garcia', 'emily.garcia@email.com', '555-0106', '600 Birch Street, Delray Beach, FL'),
('David Martinez', 'david.martinez@email.com', '555-0107', '700 Spruce Avenue, West Palm Beach, FL'),
('Jennifer Anderson', 'jennifer.anderson@email.com', '555-0108', '800 Willow Way, Boca Raton, FL'),
-- Employees
('Alice Manager', 'alice.manager@faubank.com', '555-0201', '900 Bank Street, Boca Raton, FL'),
('Bob Teller', 'bob.teller@faubank.com', '555-0202', '1000 Finance Ave, Boca Raton, FL'),
('Carol Loan', 'carol.loan@faubank.com', '555-0203', '1100 Credit Lane, Delray Beach, FL'),
('Dan Advisor', 'dan.advisor@faubank.com', '555-0204', '1200 Investment Dr, West Palm Beach, FL');

-- ===============================================
-- 3. INSERT CUSTOMERS
-- ===============================================
INSERT INTO customer (customer_id, ssn, date_of_birth) VALUES
(1, '123-45-6789', '1985-03-15'),
(2, '234-56-7890', '1990-07-22'),
(3, '345-67-8901', '1988-11-08'),
(4, '456-78-9012', '1992-05-14'),
(5, '567-89-0123', '1987-09-30'),
(6, '678-90-1234', '1991-12-03'),
(7, '789-01-2345', '1989-04-18'),
(8, '890-12-3456', '1993-08-25');

-- ===============================================
-- 4. INSERT EMPLOYEES
-- ===============================================
INSERT INTO employee (employee_id, title, hire_date, branch_id) VALUES
(9, 'Branch Manager', '2020-01-15', 1),
(10, 'Teller', '2021-03-20', 1),
(11, 'Loan Officer', '2020-06-10', 2),
(12, 'Financial Advisor', '2021-09-05', 3);

-- ===============================================
-- 5. INSERT ACCOUNTS
-- ===============================================
INSERT INTO account (customer_id, branch_id, type, balance, opened_date, status) VALUES
(1, 1, 'checking', 2500.00, '2022-01-15', 'active'),
(1, 1, 'savings', 15000.00, '2022-01-15', 'active'),
(2, 1, 'checking', 3200.50, '2022-02-20', 'active'),
(2, 2, 'savings', 8500.75, '2022-02-20', 'active'),
(3, 2, 'checking', 1800.25, '2022-03-10', 'active'),
(3, 2, 'savings', 12000.00, '2022-03-10', 'active'),
(4, 3, 'checking', 4500.00, '2022-04-05', 'active'),
(4, 3, 'savings', 20000.00, '2022-04-05', 'active'),
(5, 1, 'checking', 1200.75, '2022-05-12', 'active'),
(5, 4, 'savings', 7500.50, '2022-05-12', 'active'),
(6, 4, 'checking', 2800.00, '2022-06-18', 'active'),
(6, 5, 'savings', 11000.25, '2022-06-18', 'active'),
(7, 5, 'checking', 3500.50, '2022-07-22', 'active'),
(8, 1, 'checking', 2200.00, '2022-08-30', 'active'),
(8, 2, 'savings', 18000.00, '2022-08-30', 'active');

-- ===============================================
-- 6. INSERT LOANS
-- ===============================================
INSERT INTO loan (customer_id, branch_id, principal, interest_rate, start_date, term_months, status, collateral_desc, application_date, approval_date) VALUES
(1, 1, 25000.00, 0.0650, '2022-02-01', 60, 'active', '2020 Honda Civic', '2022-01-15', '2022-01-25'),
(2, 2, 15000.00, 0.0750, '2022-03-15', 36, 'active', '2019 Toyota Camry', '2022-03-01', '2022-03-10'),
(3, 2, 35000.00, 0.0550, '2022-04-10', 72, 'active', '2021 Ford F-150', '2022-03-25', '2022-04-05'),
(4, 3, 20000.00, 0.0700, '2022-05-20', 48, 'active', '2018 BMW 3 Series', '2022-05-05', '2022-05-15'),
(5, 1, 12000.00, 0.0800, '2022-06-05', 24, 'active', '2017 Nissan Altima', '2022-05-20', '2022-05-30');

-- ===============================================
-- 7. INSERT REPAYMENTS
-- ===============================================
INSERT INTO repayment (loan_id, due_date, amount_due, amount_paid, paid_at, method) VALUES
-- Loan 1 repayments
(1, '2022-03-01', 485.00, 485.00, '2022-03-01 10:30:00', 'ACH'),
(1, '2022-04-01', 485.00, 485.00, '2022-04-01 09:15:00', 'ACH'),
(1, '2022-05-01', 485.00, 485.00, '2022-05-01 11:45:00', 'ACH'),
(1, '2022-06-01', 485.00, 0.00, NULL, NULL),
-- Loan 2 repayments
(2, '2022-04-15', 465.00, 465.00, '2022-04-15 14:20:00', 'ACH'),
(2, '2022-05-15', 465.00, 465.00, '2022-05-15 13:10:00', 'ACH'),
(2, '2022-06-15', 465.00, 0.00, NULL, NULL),
-- Loan 3 repayments
(3, '2022-05-10', 580.00, 580.00, '2022-05-10 16:30:00', 'ACH'),
(3, '2022-06-10', 580.00, 0.00, NULL, NULL),
-- Loan 4 repayments
(4, '2022-06-20', 485.00, 485.00, '2022-06-20 12:00:00', 'ACH'),
(4, '2022-07-20', 485.00, 0.00, NULL, NULL),
-- Loan 5 repayments
(5, '2022-07-05', 545.00, 545.00, '2022-07-05 15:45:00', 'ACH'),
(5, '2022-08-05', 545.00, 0.00, NULL, NULL);

-- ===============================================
-- 8. INSERT CARDS
-- ===============================================
INSERT INTO card (account_id, card_number, exp_date, status, network, cvv_hash) VALUES
(1, '4532123456789012', '2025-12-31', 'active', 'Visa', 'abc123hash'),
(3, '5555123456789012', '2026-03-31', 'active', 'MasterCard', 'def456hash'),
(5, '6011123456789012', '2025-08-31', 'active', 'Discover', 'ghi789hash'),
(7, '4532123456789013', '2026-01-31', 'active', 'Visa', 'jkl012hash'),
(9, '5555123456789013', '2025-11-30', 'active', 'MasterCard', 'mno345hash'),
(11, '6011123456789013', '2026-02-28', 'active', 'Discover', 'pqr678hash'),
(13, '4532123456789014', '2025-09-30', 'active', 'Visa', 'stu901hash'),
(14, '5555123456789014', '2026-04-30', 'active', 'MasterCard', 'vwx234hash');

-- ===============================================
-- 9. INSERT TRANSACTIONS
-- ===============================================
INSERT INTO transaction (account_id, txn_datetime, amount, type, memo, balance_after) VALUES
-- Account 1 transactions
(1, '2022-01-15 10:00:00', 2500.00, 'deposit', 'Initial deposit', 2500.00),
(1, '2022-02-01 14:30:00', -200.00, 'withdrawal', 'ATM withdrawal', 2300.00),
(1, '2022-02-15 16:45:00', 500.00, 'deposit', 'Payroll deposit', 2800.00),
(1, '2022-03-01 09:20:00', -150.00, 'withdrawal', 'Check payment', 2650.00),
-- Account 2 transactions
(2, '2022-01-15 10:05:00', 15000.00, 'deposit', 'Initial deposit', 15000.00),
(2, '2022-02-01 11:00:00', 25.50, 'interest', 'Monthly interest', 15025.50),
(2, '2022-03-01 11:00:00', 25.75, 'interest', 'Monthly interest', 15051.25),
-- Account 3 transactions
(3, '2022-02-20 13:15:00', 3200.50, 'deposit', 'Initial deposit', 3200.50),
(3, '2022-03-15 15:30:00', -100.00, 'withdrawal', 'ATM withdrawal', 3100.50),
(3, '2022-04-01 12:00:00', 800.00, 'deposit', 'Payroll deposit', 3900.50),
-- Account 4 transactions
(4, '2022-02-20 13:20:00', 8500.75, 'deposit', 'Initial deposit', 8500.75),
(4, '2022-03-01 11:00:00', 14.17, 'interest', 'Monthly interest', 8514.92),
-- Account 5 transactions
(5, '2022-03-10 14:00:00', 1800.25, 'deposit', 'Initial deposit', 1800.25),
(5, '2022-04-10 16:45:00', -50.00, 'withdrawal', 'ATM withdrawal', 1750.25),
(5, '2022-05-10 10:30:00', 300.00, 'deposit', 'Transfer from savings', 2050.25);

-- ===============================================
-- 10. INSERT CARD TRANSACTIONS
-- ===============================================
INSERT INTO card_transaction (card_id, txn_datetime, amount, merchant, mcc, approval_code, pos_entry_mode) VALUES
(1, '2022-02-15 12:30:00', -45.50, 'Walmart Supercenter', '5411', 'APP001', 'Chip'),
(1, '2022-02-20 18:45:00', -23.75, 'Shell Gas Station', '5541', 'APP002', 'Chip'),
(2, '2022-03-10 14:20:00', -89.99, 'Target Store', '5310', 'APP003', 'Chip'),
(2, '2022-03-15 19:30:00', -15.25, 'McDonald\'s', '5814', 'APP004', 'Contactless'),
(3, '2022-04-05 11:15:00', -67.50, 'Home Depot', '5200', 'APP005', 'Chip'),
(3, '2022-04-12 16:45:00', -34.99, 'CVS Pharmacy', '5912', 'APP006', 'Chip'),
(4, '2022-05-08 13:30:00', -125.00, 'Best Buy', '5732', 'APP007', 'Chip'),
(4, '2022-05-20 20:15:00', -28.50, 'Starbucks', '5814', 'APP008', 'Contactless');

-- ===============================================
-- 11. INSERT STATEMENTS
-- ===============================================
INSERT INTO statement (account_id, period_start, period_end, opening_balance, closing_balance, generated_at) VALUES
(1, '2022-01-01', '2022-01-31', 0.00, 2500.00, '2022-02-01 00:00:00'),
(1, '2022-02-01', '2022-02-28', 2500.00, 2650.00, '2022-03-01 00:00:00'),
(2, '2022-01-01', '2022-01-31', 0.00, 15000.00, '2022-02-01 00:00:00'),
(2, '2022-02-01', '2022-02-28', 15000.00, 15025.50, '2022-03-01 00:00:00'),
(3, '2022-02-01', '2022-02-28', 0.00, 3200.50, '2022-03-01 00:00:00'),
(3, '2022-03-01', '2022-03-31', 3200.50, 3100.50, '2022-04-01 00:00:00');

-- ===============================================
-- 12. INSERT STATEMENT TRANSACTIONS
-- ===============================================
INSERT INTO statement_transaction (account_id, period_start, transaction_id, sequence_no) VALUES
-- Statement for account 1, January 2022
(1, '2022-01-01', 1, 1),
-- Statement for account 1, February 2022
(1, '2022-02-01', 2, 1),
(1, '2022-02-01', 3, 2),
(1, '2022-02-01', 4, 3),
-- Statement for account 2, January 2022
(2, '2022-01-01', 5, 1),
-- Statement for account 2, February 2022
(2, '2022-02-01', 6, 1),
-- Statement for account 3, February 2022
(3, '2022-02-01', 8, 1),
-- Statement for account 3, March 2022
(3, '2022-03-01', 9, 1),
(3, '2022-03-01', 10, 2);

-- ===============================================
-- 13. INSERT CUSTOMER EMPLOYEE ASSIGNMENTS
-- ===============================================
INSERT INTO customer_employee (customer_id, employee_id, assigned_at) VALUES
(1, 9, '2022-01-15 10:00:00'),
(2, 9, '2022-02-20 10:00:00'),
(3, 11, '2022-03-10 10:00:00'),
(4, 11, '2022-04-05 10:00:00'),
(5, 9, '2022-05-12 10:00:00'),
(6, 12, '2022-06-18 10:00:00'),
(7, 12, '2022-07-22 10:00:00'),
(8, 10, '2022-08-30 10:00:00');
