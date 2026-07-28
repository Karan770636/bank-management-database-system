USE BankManagementSystem;
GO
CREATE PROCEDURE sp_TransferFunds
    @FromAccountID INT,
    @ToAccountID INT,
    @Amount DECIMAL(18,2)
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        UPDATE Account SET Balance = Balance - @Amount WHERE AccountID = @FromAccountID;

        IF (SELECT Balance FROM Account WHERE AccountID = @FromAccountID) < 0
            THROW 50001, 'Insufficient funds', 1;

        UPDATE Account SET Balance = Balance + @Amount WHERE AccountID = @ToAccountID;

        INSERT INTO TransactionLog (AccountID, TransactionType, Amount) VALUES (@FromAccountID, 'Debit', @Amount);
        INSERT INTO TransactionLog (AccountID, TransactionType, Amount) VALUES (@ToAccountID, 'Credit', @Amount);

        COMMIT TRANSACTION;
        PRINT 'Transfer successful';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Transfer failed: ' + ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO
EXEC sp_TransferFunds @FromAccountID = 1, @ToAccountID = 2, @Amount = 500;
SELECT * FROM Account;
SELECT * FROM TransactionLog;

EXEC sp_TransferFunds @FromAccountID = 1, @ToAccountID = 2, @Amount = 999999;
SELECT * FROM Account;  -- balances should be UNCHANGED



