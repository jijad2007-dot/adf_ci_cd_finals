-- Create schema
CREATE SCHEMA metadata;
GO

-- Create watermark table
CREATE TABLE metadata.table_watermarks (
    table_name      VARCHAR(100)   NOT NULL PRIMARY KEY,
    watermark_value DATETIME2      NOT NULL
);
GO
