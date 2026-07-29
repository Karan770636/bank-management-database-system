# Bank Management & Transaction System

A normalized relational database for core banking operations — account management, fund transfers, automated auditing, and reporting — built on Microsoft SQL Server with T-SQL, and visualized through Power BI.

## Overview

This project models a simplified banking system end-to-end: schema design, transactional business logic, automatic auditing via triggers, performance optimization through indexing, and a reporting layer — the same building blocks used in real enterprise database applications.

## Entity-Relationship Diagram

> Note: To view this ER diagram as a rendered image in VS Code, use a Mermaid-enabled Markdown preview extension such as Markdown Preview Enhanced.

```mermaid
erDiagram
    BRANCH ||--o{ ACCOUNT : has
    CUSTOMER ||--o{ ACCOUNT : owns
    ACCOUNT ||--o{ TRANSACTIONLOG : records
    TRANSACTIONLOG ||--o{ AUDITLOG : triggers

    BRANCH {
        int BranchID PK
        varchar BranchName
        varchar City
    }
    CUSTOMER {
        int CustomerID PK
        varchar FullName
        varchar Email
        varchar Phone
    }
    ACCOUNT {
        int AccountID PK
        int CustomerID FK
        int BranchID FK
        varchar AccountType
        decimal Balance
        datetime CreatedDate
    }
    TRANSACTIONLOG {
        int TransactionID PK
        int AccountID FK
        varchar TransactionType
        decimal Amount
        datetime TransactionDate
    }
    AUDITLOG {
        int AuditID PK
        varchar TableName
        varchar Action
        datetime ActionDate
        varchar Details
    }
```

## Features

- **Normalized schema (3NF)** — five entities (`Branch`, `Customer`, `Account`, `TransactionLog`, `AuditLog`) linked by foreign keys, eliminating redundancy and enforcing referential integrity.
- **Transactional stored procedures** — `sp_TransferFunds`, `sp_Deposit`, `sp_OpenAccount` use explicit `BEGIN TRANSACTION` / `COMMIT` / `ROLLBACK` with `TRY...CATCH` error handling, guaranteeing atomic fund transfers with no partial updates on failure.
- **Automated auditing** — an `AFTER INSERT` trigger on `TransactionLog` writes every transaction to `AuditLog` automatically, with no reliance on application code to log correctly.
- **Reporting view** — `vw_AccountSummary` joins Customer, Branch, and Account data for downstream reporting without exposing base tables directly.
- **User-defined function** — `fn_GetAccountBalance` for real-time balance lookups.
- **Performance tuning** — non-clustered indexes on frequently joined/filtered foreign-key columns, validated with SSMS execution plans (confirmed Index Seek over Table Scan).
- **Concurrency control testing** — verified dirty reads under `READ UNCOMMITTED` vs. blocking behavior under `READ COMMITTED`.
- **BI reporting** — Power BI dashboards connected directly to the live database for branch-wise balance summaries and monthly transaction volume.

## Tech Stack

`MS SQL Server` · `T-SQL` · `SSMS` · `Power BI` · `Git`

## Repository Structure

```
bank-management-database-system/
├── schema/           # Table creation scripts
├── procedures/        # Stored procedures
├── triggers/           # Triggers
├── functions/          # UDFs and views
├── indexes/             # Indexing scripts
├── screenshots/          # Execution plans, transfer/rollback proof, dashboards
└── README.md
```

## How to Run

Execute the scripts in this order using SQL Server Management Studio (SSMS):

1. `schema/` — creates the database and all tables
2. `procedures/` — adds `sp_TransferFunds`, `sp_Deposit`, `sp_OpenAccount`
3. `triggers/` — adds the audit trigger
4. `functions/` — adds the view and UDF
5. `indexes/` — applies performance indexes

Sample test:
```sql
EXEC sp_TransferFunds @FromAccountID = 1, @ToAccountID = 2, @Amount = 500;
SELECT * FROM Account;
SELECT * FROM TransactionLog;
SELECT * FROM AuditLog;
```

## Key Learnings

- **Normalization**: designing up to 3NF removes redundancy and transitive dependencies, keeping each table dependent only on its own primary key.
- **ACID compliance**: wrapping multi-step operations (debit + credit + logging) in a transaction with rollback-on-error guarantees atomicity even when a step fails midway.
- **Indexing trade-offs**: indexing foreign-key columns used in frequent joins/filters turns table scans into index seeks, directly improving query performance.
- **Isolation levels**: lower isolation levels (`READ UNCOMMITTED`) allow dirty reads, while `READ COMMITTED` blocks concurrent reads on uncommitted data — a core concurrency-control trade-off in real systems.

## Author

**Karan Mahadev Khande**
Computer Engineering | Database & Software Development
- GitHub: [Karan770636](https://github.com/Karan770636)
- LinkedIn: [Karan Khande](https://www.linkedin.com/in/karan-khande-360086302/)
