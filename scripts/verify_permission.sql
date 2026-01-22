EXECUTE AS USER = 'app_user';
SELECT CustomerId, FullName, NationalId
FROM payments.Customers
REVERT;
GO

DECLARE @ni NVARCHAR(200) = N'BO-987654'
EXEC payments.usp_GetCustomerByNationalId @NationalId = @ni
GO
