DECLARE @ni NVARCHAR(200) = N'BO-987654'
DECLARE @cn NVARCHAR(200) = N'5500000000000004'

EXEC payments.usp_CreateCustomer
    @FullName = N'Carlos Perez',
    @NationalId = @ni,
    @CreditCardNo = @cn;
GO

DECLARE @ni1 NVARCHAR(200) = N'BO-123456'
DECLARE @cn1 NVARCHAR(200) = N'4111111111111111'

EXEC payments.usp_CreateCustomer
    @FullName = N'Ana Gomez',
    @NationalId = @ni1,
    @CreditCardNo = @cn1;
