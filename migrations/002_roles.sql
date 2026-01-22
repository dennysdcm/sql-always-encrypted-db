USE SecurePaymentsDb;
GO

CREATE ROLE app_reader;
CREATE ROLE app_writer;
CREATE ROLE dba_ops;
GO

GRANT SELECT ON SCHEMA::payments TO app_reader;

GRANT INSERT, UPDATE ON SCHEMA::payments TO app_writer;

GRANT VIEW DEFINITION TO dba_ops;
GRANT ALTER, CONTROL ON DATABASE::SecurePaymentsDb TO dba_ops;
DENY SELECT ON SCHEMA::payments TO dba_ops;
GO

CREATE LOGIN app_user WITH PASSWORD = 'AppUser!123';
CREATE USER app_user FOR LOGIN app_user;
ALTER ROLE app_reader ADD MEMBER app_user;
ALTER ROLE app_writer ADD MEMBER app_user;
GO
