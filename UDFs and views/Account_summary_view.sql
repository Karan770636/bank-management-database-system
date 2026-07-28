CREATE VIEW vw_AccountSummary AS
SELECT a.AccountID, c.FullName, b.BranchName, a.AccountType, a.Balance
FROM Account a
JOIN Customer c ON a.CustomerID = c.CustomerID
JOIN Branch b ON a.BranchID = b.BranchID;
GO

SELECT * FROM vw_AccountSummary;