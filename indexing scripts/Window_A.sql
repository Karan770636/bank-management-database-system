USE BankManagementSystem;
GO
BEGIN TRANSACTION;
   UPDATE Account SET Balance = Balance - 100 WHERE AccountID = 1;
   -- don't commit yet

--ROLLBACK TRANSACTION; 
COMMIT TRANSACTION;
