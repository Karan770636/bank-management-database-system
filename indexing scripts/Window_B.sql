USE BankManagementSystem;
GO
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
   SELECT Balance FROM Account WHERE AccountID = 1;  -- sees the uncommitted change ("dirty read")


SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
   SELECT Balance FROM Account WHERE AccountID = 1;  -- this will WAIT until Window A commits/rolls back