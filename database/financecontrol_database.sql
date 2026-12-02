
-- =====================================================
-- FINANCECONTROL
-- DATABASE SCHEMA
-- MySQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS finance_tracker
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE finance_tracker;

-- 1. USERS

CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- 2. CATEGORIES

CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    type ENUM('INCOME', 'EXPENSE') NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_categories_id_user (id, user_id),

    CONSTRAINT fk_categories_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
) ENGINE=InnoDB;



-- 3. ACCOUNTS

CREATE TABLE accounts (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    account_type ENUM('CHECKING', 'SAVINGS', 'CREDIT') NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_accounts_id_user (id, user_id),

    CONSTRAINT fk_accounts_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
) ENGINE=InnoDB;


-- 4. TRANSACTIONS

CREATE TABLE transactions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    description VARCHAR(255) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    type ENUM('INCOME', 'EXPENSE') NOT NULL,
    transaction_date DATE NOT NULL,
    status ENUM('PENDING', 'COMPLETED', 'CANCELLED')
        NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_transactions_user_date (user_id, transaction_date),

    CONSTRAINT fk_transactions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_transactions_account_user
        FOREIGN KEY (account_id, user_id)
        REFERENCES accounts(id, user_id),

    CONSTRAINT fk_transactions_category_user
        FOREIGN KEY (category_id, user_id)
        REFERENCES categories(id, user_id),

    CONSTRAINT chk_transactions_amount
        CHECK (amount > 0)
) ENGINE=InnoDB;


-- 5. BILLS

CREATE TABLE bills (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    description VARCHAR(255) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    status ENUM('PENDING', 'PAID', 'OVERDUE', 'CANCELLED')
        NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_bills_user_due_date (user_id, due_date),

    CONSTRAINT fk_bills_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_bills_account_user
        FOREIGN KEY (account_id, user_id)
        REFERENCES accounts(id, user_id),

    CONSTRAINT fk_bills_category_user
        FOREIGN KEY (category_id, user_id)
        REFERENCES categories(id, user_id),

    CONSTRAINT chk_bills_amount
        CHECK (amount > 0)
) ENGINE=InnoDB;


-- 6. INVOICES
-- CREDIT CARD INVOICES

CREATE TABLE invoices (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    closed_at TIMESTAMP NULL DEFAULT NULL,
    due_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status ENUM('OPEN', 'CLOSED', 'OVERDUE', 'CANCELLED', 'PAID')
        NOT NULL DEFAULT 'OPEN',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_invoices_user_due_date (user_id, due_date),

    CONSTRAINT fk_invoices_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_invoices_account_user
        FOREIGN KEY (account_id, user_id)
        REFERENCES accounts(id, user_id),

    CONSTRAINT chk_invoices_amount
        CHECK (total_amount >= 0),

    CONSTRAINT chk_invoices_period
        CHECK (start_date <= end_date)
) ENGINE=InnoDB;


-- =====================================================
-- END OF DATABASE SCHEMA
-- =====================================================

/*
FUTURE FEATURES

[ ] Recurring Bills
[ ] Financial Transfers
[ ] Financial Goals
[ ] Monthly Budgets
[ ] Spending Alerts
[ ] Financial Reports
[ ] Audit Log
*/
