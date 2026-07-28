CREATE FUNCTION fn_GetAccountBalance (@AccountID INT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    RETURN (SELECT Balance FROM Account WHERE AccountID = @AccountID);
END;
GO

SELECT dbo.fn_GetAccountBalance(1);