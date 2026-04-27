-- ============================================================
-- Expense Tracker Database Setup
-- Run this file in MySQL before starting the backend
-- ============================================================

-- Create and select the database
CREATE DATABASE IF NOT EXISTS expense_tracker;
USE expense_tracker;

-- ============================================================
-- USERS TABLE
-- Stores registered user accounts
-- ============================================================
CREATE TABLE IF NOT EXISTS Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique ID for each user
    name    VARCHAR(100) NOT NULL,             -- Full name of the user
    email   VARCHAR(150) NOT NULL UNIQUE,      -- Email (must be unique)
    password VARCHAR(255) NOT NULL,            -- Plain-text password (beginner-friendly)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- EXPENSES TABLE
-- Stores expenses linked to a specific user
-- ============================================================
CREATE TABLE IF NOT EXISTS Expenses (
    expense_id  INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each expense
    user_id     INT NOT NULL,                     -- Foreign key → Users.user_id
    amount      DECIMAL(10, 2) NOT NULL,          -- Expense amount (e.g., 150.75)
    category    VARCHAR(100) NOT NULL,             -- Category (Food, Travel, etc.)
    description TEXT,                              -- Optional description
    date        DATE NOT NULL,                     -- Date of the expense
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- Foreign key constraint: deletes expenses when a user is deleted
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- ============================================================
-- Sample Data (optional — for testing)
-- ============================================================
-- INSERT INTO Users (name, email, password) VALUES ('Alice', 'alice@example.com', 'pass123');
-- INSERT INTO Expenses (user_id, amount, category, description, date)
--   VALUES (1, 250.00, 'Food', 'Dinner at restaurant', '2024-06-01');
USE expense_tracker;
SHOW TABLES;
-- Should show: Expenses, Users
