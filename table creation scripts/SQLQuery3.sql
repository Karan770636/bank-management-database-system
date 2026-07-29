SELECT @@VERSION;
CREATE DATABASE BankManagementSystem;
GO

USE BankManagementSystem;
GO
CREATE TABLE Branch (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50)
);

CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15)
);

CREATE TABLE Account (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customer(CustomerID),
    BranchID INT FOREIGN KEY REFERENCES Branch(BranchID),
    AccountType VARCHAR(20) CHECK (AccountType IN ('Savings','Current')),
    Balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE TransactionLog (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT FOREIGN KEY REFERENCES Account(AccountID),
    TransactionType VARCHAR(20),
    Amount DECIMAL(18,2),
    TransactionDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE AuditLog (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TableName VARCHAR(50),
    Action VARCHAR(50),
    ActionDate DATETIME DEFAULT GETDATE(),
    Details VARCHAR(255)
);

INSERT INTO Branch (BranchName, City) VALUES ('Baner Branch', 'Pune'), ('Kothrud Branch', 'Pune');

INSERT INTO Customer (FullName, Email, Phone) VALUES
('Karan Khande', 'karan@example.com', '9665397198'),
('Test User', 'test@example.com', '9999999999');

INSERT INTO Account (CustomerID, BranchID, AccountType, Balance) VALUES
(1, 1, 'Savings', 5000.00),
(2, 1, 'Savings', 3000.00);

INSERT INTO Customer (FullName, Email, Phone) VALUES
('Vinit Rokade', 'vinit@example.com', '9665392348');

SELECT * FROM Customer;
SELECT * FROM Account;