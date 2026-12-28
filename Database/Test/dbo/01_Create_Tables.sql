IF NOT EXISTS( SELECT * FROM sys.tables where name = 'Customers')
BEGIN
    -- Create table
    CREATE TABLE dbo.Customers (
        CustomerID    INT IDENTITY(1,1) PRIMARY KEY,
        CustomerName  VARCHAR(100)    NOT NULL,
        Region        VARCHAR(50)     NOT NULL,
        Email         VARCHAR(100)    NULL,
        ModifiedDate  DATETIME2       NOT NULL DEFAULT SYSUTCDATETIME()
    );
END
GO
