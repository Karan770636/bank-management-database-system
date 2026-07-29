CREATE NONCLUSTERED INDEX IX_Account_CustomerID ON Account(CustomerID);
CREATE NONCLUSTERED INDEX IX_TransactionLog_AccountID ON TransactionLog(AccountID);

SELECT * FROM TransactionLog WHERE AccountID = 1;