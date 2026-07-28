CREATE PROCEDURE sp_Deposit
    @AccountID INT, @Amount DECIMAL(18,2)
AS
BEGIN
    UPDATE Account SET Balance = Balance + @Amount WHERE AccountID = @AccountID;
    INSERT INTO TransactionLog (AccountID, TransactionType, Amount) VALUES (@AccountID, 'Credit', @Amount);
END;
GO


EXEC sp_Deposit @AccountID = 1, @Amount =100000;
select * from Account;