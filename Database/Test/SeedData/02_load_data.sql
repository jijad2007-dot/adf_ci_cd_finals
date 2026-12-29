IF (SELECT COUNT(*) FROM dbo.Customers) = 0
BEGIN
  INSERT INTO dbo.Customers (CustomerName, Region, Email, ModifiedDate)
  VALUES
  ('Ananya Joshi', 'East',  'ananya.joshi@example.com', SYSUTCDATETIME()),
  ('Manish Reddy', 'West',  'manish.reddy@example.com', SYSUTCDATETIME());
END
GO
    -- Insert current watermark for Customers and Products
IF (SELECT COUNT(*) FROM metadata.table_watermarks) = 0
BEGIN
    INSERT INTO metadata.table_watermarks (table_name, watermark_value)
    VALUES
    ('customers', SYSUTCDATETIME()),
    ('products',  SYSUTCDATETIME());
END
GO
IF (SELECT COUNT(*) FROM Products) = 0
BEGIN
    INSERT INTO dbo.Products (ProductName, Category, UnitPrice, ModifiedDate)
    VALUES
    ('Wireless Mouse',        'Electronics', 599.00,  SYSUTCDATETIME()),
    ('Mechanical Keyboard',   'Electronics', 2499.00, SYSUTCDATETIME()),
    ('USB-C Hub',             'Electronics', 1299.00, SYSUTCDATETIME()),
    ('Office Chair',          'Furniture',   6999.00, SYSUTCDATETIME()),
    ('Standing Desk',         'Furniture',   14999.00,SYSUTCDATETIME()),
    ('LED Desk Lamp',         'Furniture',   899.00,  SYSUTCDATETIME()),
    ('Notebook Set',          'Stationery',  199.00,  SYSUTCDATETIME()),
    ('Gel Pens (Pack of 10)', 'Stationery',  149.00,  SYSUTCDATETIME()),
    ('Whiteboard',            'Stationery',  1799.00, SYSUTCDATETIME()),
    ('Sticky Notes Combo',    'Stationery',  249.00,  SYSUTCDATETIME());

   INSERT INTO dbo.Products (ProductName, Category, UnitPrice, ModifiedDate)
  VALUES
  ('Bluetooth Speaker',  'Electronics', 1999.00, SYSUTCDATETIME()),
  ('Ergonomic Footrest', 'Furniture',   1499.00, SYSUTCDATETIME()),
  ('Highlighter Set',    'Stationery',  99.00,   SYSUTCDATETIME());
END
GO
IF (SELECT COUNT(*) FROM metadata.table_list) = 0
BEGIN
    -- Insert records (lowercase)
    INSERT INTO metadata.table_list (table_name)
    VALUES
    ('customers'),
    ('products');
END
GO

-- Seed data (older dates simulate "already loaded" history)
INSERT INTO dbo.Products (ProductName, Category, UnitPrice, ModifiedDate)
VALUES
('Wireless Mouse',        'Electronics', 599.00,  '2024-01-04 10:00:00'),
('Mechanical Keyboard',   'Electronics', 2499.00, '2024-01-09 11:30:00'),
('USB-C Hub',             'Electronics', 1299.00, '2024-01-14 09:15:00'),
('Office Chair',          'Furniture',   6999.00, '2024-01-30 14:00:00'),
('Standing Desk',         'Furniture',   14999.00,'2024-02-08 13:20:00'),
('LED Desk Lamp',         'Furniture',   899.00,  '2024-02-18 15:45:00'),
('Notebook Set',          'Stationery',  199.00,  '2024-02-28 08:30:00'),
('Gel Pens (Pack of 10)', 'Stationery',  149.00,  '2024-03-07 10:10:00'),
('Whiteboard',            'Stationery',  1799.00, '2024-03-14 12:00:00'),
('Sticky Notes Combo',    'Stationery',  249.00,  '2024-03-19 16:30:00');
GO
