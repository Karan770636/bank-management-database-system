CREATE TRIGGER trg_AuditTransaction
ON TransactionLog
AFTER INSERT
AS
BEGIN
    INSERT INTO AuditLog (TableName, Action, Details)
    SELECT 'TransactionLog', 'INSERT', CONCAT('New txn on Account ', AccountID, ' Amount: ', Amount)
    FROM inserted;
END;
GO

EXEC sp_Deposit @AccountID = 1, @Amount = 100;
SELECT * FROM AuditLog;   -- should show a new row automatically