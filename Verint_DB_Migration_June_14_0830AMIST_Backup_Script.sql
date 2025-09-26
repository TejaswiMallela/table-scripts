DECLARE @name NVARCHAR(256)          -- Database name
DECLARE @path NVARCHAR(512)          -- Backup directory path
DECLARE @fileName NVARCHAR(512),
        @fileName1 NVARCHAR(512),
        @fileName2 NVARCHAR(512),
        @fileName3 NVARCHAR(512),
        @fileName4 NVARCHAR(512)     -- Backup file names
DECLARE @fileDate NVARCHAR(40)       -- Timestamp for filenames
DECLARE @title NVARCHAR(512) = ''    -- Backup title

-- Set backup path
SET @path = 'I:\Backups2024\'  

-- Generate timestamp format: YYYYMMDD_HHMMSS
SELECT @fileDate = REPLACE(REPLACE(REPLACE(CONVERT(VARCHAR(20), GETDATE(), 20), ' ', '_'), '-', ''), ':', '')

-- Cursor to loop through selected databases only
DECLARE db_cursor CURSOR READ_ONLY FOR  
SELECT name 
FROM master.sys.databases 
WHERE name IN ('BPMAINDB', 'BPWAREHOUSEDB', 'PCMON')  
  AND state = 0                
  AND is_in_standby = 0        
ORDER BY name

OPEN db_cursor   
FETCH NEXT FROM db_cursor INTO @name   

WHILE @@FETCH_STATUS = 0   
BEGIN   
    -- Handle single-file backup for PCMON
    IF @name IN ('PCMON')
    BEGIN
        SET @fileName = @path + @name + '\' + @name + '_full_' + @fileDate + '.BAK'
        SET @title = @name + '-Full Database Backup ' + @fileDate

        BACKUP DATABASE @name 
        TO DISK = @fileName 
        WITH INIT, NAME = @title
    END
    ELSE
    BEGIN
        -- Handle 4-part striped backup for BPMAINDB and BPWAREHOUSEDB
        PRINT @name + ' 4 parts'
        SET @fileName1 = @path + @name + '\' + @name + '_full1_' + @fileDate + '.BAK'
        SET @fileName2 = @path + @name + '\' + @name + '_full2_' + @fileDate + '.BAK'
        SET @fileName3 = @path + @name + '\' + @name + '_full3_' + @fileDate + '.BAK'
        SET @fileName4 = @path + @name + '\' + @name + '_full4_' + @fileDate + '.BAK'
        SET @title = @name + '-Full Database Backup - ' + @fileDate

        BACKUP DATABASE @name 
        TO DISK = @fileName1, DISK = @fileName2, DISK = @fileName3, DISK = @fileName4
        WITH INIT, NAME = @title
    END

    FETCH NEXT FROM db_cursor INTO @name   
END   

CLOSE db_cursor   
DEALLOCATE db_cursor
