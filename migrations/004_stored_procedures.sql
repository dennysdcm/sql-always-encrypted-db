USE SecurePaymentsDb;
GO

CREATE OR ALTER PROCEDURE payments.usp_CreateCustomer
(
    @FullName NVARCHAR(200),
    @NationalId NVARCHAR(200),
    @CreditCardNo NVARCHAR(200)
)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO payments.Customers
    (
        FullName,
        NationalId,
        CreditCardNo
    )
    VALUES
    (
        @FullName,
        @NationalId,
        @CreditCardNo
    );
END;
GO

CREATE OR ALTER PROCEDURE payments.usp_GetCustomerByNationalId
(
    @NationalId NVARCHAR(200)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CustomerId,
        FullName,
        NationalId,
        CreatedAt
    FROM payments.Customers
    WHERE NationalId = @NationalId;
END;
GO

CREATE OR ALTER PROCEDURE payments.usp_UpdateCreditCard
(
    @CustomerId INT,
    @CreditCardNo NVARCHAR(200)
)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE payments.Customers
    SET CreditCardNo = @CreditCardNo
    WHERE CustomerId = @CustomerId;
END;
GO

CREATE OR ALTER PROCEDURE payments.usp_DeleteCustomer
(
    @CustomerId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM payments.Customers
    WHERE CustomerId = @CustomerId;
END;
GO

GRANT EXECUTE ON payments.usp_GetCustomerByNationalId TO app_reader;

GRANT EXECUTE ON payments.usp_CreateCustomer TO app_writer;
GRANT EXECUTE ON payments.usp_UpdateCreditCard TO app_writer;
GRANT EXECUTE ON payments.usp_DeleteCustomer TO app_writer;
GO
