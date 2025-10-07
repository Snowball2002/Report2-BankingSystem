-- ===============================================
-- Banking System Database Schema
-- Based on Report 1 E-R Diagram
-- ===============================================

-- Create the banking database
DROP DATABASE IF EXISTS banking_system;
CREATE DATABASE banking_system;
USE banking_system;

-- ===============================================
-- 1. PARTY (Super Entity)
-- ===============================================
CREATE TABLE party (
    party_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===============================================
-- 2. BRANCH
-- ===============================================
CREATE TABLE branch (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===============================================
-- 3. CUSTOMER (Sub Entity of Party)
-- ===============================================
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    ssn VARCHAR(11) UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES party(party_id) ON DELETE CASCADE
);

-- ===============================================
-- 4. EMPLOYEE (Sub Entity of Party)
-- ===============================================
CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    branch_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES party(party_id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES branch(branch_id) ON DELETE RESTRICT
);

-- ===============================================
-- 5. ACCOUNT
-- ===============================================
CREATE TABLE account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    type ENUM('checking', 'savings') NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00 CHECK (balance >= 0),
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'inactive', 'closed') DEFAULT 'active',
    opened_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE RESTRICT,
    FOREIGN KEY (branch_id) REFERENCES branch(branch_id) ON DELETE RESTRICT
);

-- ===============================================
-- 6. LOAN
-- ===============================================
CREATE TABLE loan (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    principal DECIMAL(15,2) NOT NULL CHECK (principal > 0),
    interest_rate DECIMAL(5,4) NOT NULL CHECK (interest_rate >= 0),
    start_date DATE NOT NULL,
    term_months INT NOT NULL CHECK (term_months > 0),
    status ENUM('active', 'paid_off', 'defaulted') DEFAULT 'active',
    collateral_desc TEXT,
    application_date DATE NOT NULL,
    approval_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE RESTRICT,
    FOREIGN KEY (branch_id) REFERENCES branch(branch_id) ON DELETE RESTRICT,
    CHECK (approval_date >= application_date)
);

-- ===============================================
-- 7. REPAYMENT
-- ===============================================
CREATE TABLE repayment (
    repayment_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    due_date DATE NOT NULL,
    amount_due DECIMAL(10,2) NOT NULL CHECK (amount_due > 0),
    amount_paid DECIMAL(10,2) DEFAULT 0.00,
    paid_at TIMESTAMP NULL,
    method ENUM('ACH', 'cash', 'debit_card') NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (loan_id) REFERENCES loan(loan_id) ON DELETE CASCADE
);

-- ===============================================
-- 8. CARD
-- ===============================================
CREATE TABLE card (
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    card_number VARCHAR(16) UNIQUE NOT NULL,
    exp_date DATE NOT NULL,
    status ENUM('active', 'inactive', 'expired', 'cancelled') DEFAULT 'active',
    network ENUM('Visa', 'MasterCard', 'Discover', 'American Express') NOT NULL,
    cvv_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES account(account_id) ON DELETE CASCADE
);

-- ===============================================
-- 9. TRANSACTION
-- ===============================================
CREATE TABLE transaction (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    txn_datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    type ENUM('deposit', 'withdrawal', 'transfer', 'fee', 'interest') NOT NULL,
    memo VARCHAR(255),
    balance_after DECIMAL(15,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES account(account_id) ON DELETE CASCADE
);

-- ===============================================
-- 10. CARD TRANSACTION
-- ===============================================
CREATE TABLE card_transaction (
    card_txn_id INT PRIMARY KEY AUTO_INCREMENT,
    card_id INT NOT NULL,
    txn_datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    merchant VARCHAR(100) NOT NULL,
    mcc VARCHAR(4),
    approval_code VARCHAR(20),
    pos_entry_mode VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (card_id) REFERENCES card(card_id) ON DELETE CASCADE
);

-- ===============================================
-- 11. STATEMENT (Weak Entity)
-- ===============================================
CREATE TABLE statement (
    account_id INT NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    opening_balance DECIMAL(15,2) NOT NULL,
    closing_balance DECIMAL(15,2) NOT NULL,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (account_id, period_start),
    FOREIGN KEY (account_id) REFERENCES account(account_id) ON DELETE CASCADE,
    CHECK (period_end >= period_start)
);

-- ===============================================
-- 12. STATEMENT TRANSACTION (Relationship Table)
-- ===============================================
CREATE TABLE statement_transaction (
    account_id INT NOT NULL,
    period_start DATE NOT NULL,
    transaction_id INT NOT NULL,
    sequence_no INT NOT NULL,
    PRIMARY KEY (account_id, period_start, transaction_id),
    FOREIGN KEY (account_id, period_start) REFERENCES statement(account_id, period_start) ON DELETE CASCADE,
    FOREIGN KEY (transaction_id) REFERENCES transaction(transaction_id) ON DELETE CASCADE
);

-- ===============================================
-- 13. CUSTOMER EMPLOYEE ASSIGNMENT
-- ===============================================
CREATE TABLE customer_employee (
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id, employee_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id) ON DELETE CASCADE
);

-- ===============================================
-- INDEXES FOR PERFORMANCE
-- ===============================================
CREATE INDEX idx_customer_ssn ON customer(ssn);
CREATE INDEX idx_account_customer ON account(customer_id);
CREATE INDEX idx_account_branch ON account(branch_id);
CREATE INDEX idx_transaction_account ON transaction(account_id);
CREATE INDEX idx_transaction_datetime ON transaction(txn_datetime);
CREATE INDEX idx_loan_customer ON loan(customer_id);
CREATE INDEX idx_loan_branch ON loan(branch_id);
CREATE INDEX idx_repayment_loan ON repayment(loan_id);
CREATE INDEX idx_card_account ON card(account_id);
CREATE INDEX idx_card_transaction_card ON card_transaction(card_id);
CREATE INDEX idx_statement_account ON statement(account_id);
