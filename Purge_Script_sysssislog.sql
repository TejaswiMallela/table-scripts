
--- One-By-One statement execution
-- DELETE RECORDS FROM sysssislog <=2024
--SELECT MIN([starttime]) FROM sysssislog

GO
DELETE FROM sysssislog WHERE YEAR([starttime])<=2015
GO

DELETE FROM sysssislog WHERE YEAR([starttime])<=2017
GO

DELETE FROM sysssislog WHERE YEAR([starttime])<=2019
GO

DELETE FROM sysssislog WHERE YEAR([starttime])<=2021
GO

DELETE FROM sysssislog WHERE YEAR([starttime])<=2023
GO

DELETE FROM sysssislog WHERE YEAR([starttime])<=2023
GO

UPDATE STATISTICS sysssislog WITH FULLSCAN;
GO

ALTER INDEX ALL ON sysssislog REBUILD;

GO