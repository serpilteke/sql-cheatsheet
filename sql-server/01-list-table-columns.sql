/* SQL Server: Tablodaki kolon adlarını listeleme */

-- Yöntem 1: INFORMATION_SCHEMA.COLUMNS
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'TabloAdin';
-- İsteğe bağlı: AND TABLE_SCHEMA = 'dbo'

-- Yöntem 2: sys.columns
SELECT c.name AS ColumnName
FROM sys.columns c
JOIN sys.tables t ON c.object_id = t.object_id
WHERE t.name = 'TabloAdin';
-- İsteğe bağlı: AND SCHEMA_NAME(t.schema_id) = 'dbo'

-- Yöntem 3: sp_help
EXEC sp_help 'dbo.TabloAdin';

-- Yöntem 4: STRING_AGG (SQL Server 2017+)
SELECT STRING_AGG(COLUMN_NAME, ', ')
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'TabloAdin';
