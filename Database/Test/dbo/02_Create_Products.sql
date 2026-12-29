-- Create table
CREATE TABLE dbo.Products (
    ProductID     INT IDENTITY(1,1) PRIMARY KEY,
    ProductName   VARCHAR(100)    NOT NULL,
    Category      VARCHAR(50)     NOT NULL,
    UnitPrice     DECIMAL(10,2)   NOT NULL,
    ModifiedDate  DATETIME2       NOT NULL DEFAULT SYSUTCDATETIME()
);
GO
