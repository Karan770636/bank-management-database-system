CREATE PROCEDURE sp_OpenAccount
    @CustomerID INT, @BranchID INT, @AccountType VARCHAR(20), @InitialDeposit DECIMAL(18,2)
AS
BEGIN
    INSERT INTO Account (CustomerID, BranchID, AccountType, Balance)
    VALUES (@CustomerID, @BranchID, @AccountType, @InitialDeposit);
END;
GO

CREATE PROCEDURE sp_Deposit
    @AccountID INT, @Amount DECIMAL(18,2)
AS
BEGIN
    UPDATE Account SET Balance = Balance + @Amount WHERE AccountID = @AccountID;
    INSERT INTO TransactionLog (AccountID, TransactionType, Amount) VALUES (@AccountID, 'Credit', @Amount);
END;
GO

EXEC sp_OpenAccount @CustomerID =3 ,@BranchID =2 ,@AccountType ='Savings' , @InitialDeposit =10000 ;
select * from Account;