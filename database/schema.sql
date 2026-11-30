
-- Database: `finance_tracker

CREATE DATABASE IF NOT EXISTS finance_tracker;
USE finance_tracker;

-- Table structure for table `users`
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table structure for table `categories`
CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, -- BIGINT: identifier with a large numeric range
    name VARCHAR(100) NOT NULL,
    type ENUM('INCOME', 'EXPENSE') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id BIGINT NOT NULL,

    FOREIGN KEY (user_id) REFERENCES users(id)
);


-- Table structure for table `accounts`
CREATE TABLE accounts (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL, -- VARCHAR: variable-length string
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    account_type ENUM('CHECKING', 'SAVINGS', 'CREDIT') NOT NULL,

    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Table structure for table `transactions`
CREATE TABLE transactions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    description VARCHAR(255) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    type ENUM('INCOME', 'EXPENSE') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_date DATE NOT NULL,
    status ENUM('PENDING', 'COMPLETED', 'CANCELLED') DEFAULT 'PENDING',
    
    FOREIGN KEY (user_id) REFERENCES users(id), 
    FOREIGN KEY (account_id) REFERENCES accounts(id),
    FOREIGN KEY (category_id) REFERENCES categories(id) -- Foreign key references another table
);

-- Table structure for table `bills`

CREATE TABLE bills (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    description VARCHAR(255) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    status ENUM('PENDING', 'PAID', 'OVERDUE', 'CANCELLED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (account_id) REFERENCES accounts(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);


/*
=======================================
FUTURE FEATURES
=========================================

[ ] Recurring Bills
[ ] Financial Transfers
[ ] Financial Goals
[ ] Monthly Budgets
[ ] Spending Alerts
[ ] Financial Reports
[ ] Audit Log
*/