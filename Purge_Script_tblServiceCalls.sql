
-- DELETE RECORDS FROM [dbo].[tblServiceCalls] till 2024
--SELECT MIN([createdOn]) FROM [dbo].[tblServiceCalls]

GO
DELETE FROM [dbo].[tblServiceCalls] WHERE YEAR([createdOn])<=2013
GO

DELETE FROM [dbo].[tblServiceCalls] WHERE YEAR([createdOn])<=2015
GO

DELETE FROM [dbo].[tblServiceCalls] WHERE YEAR([createdOn])<=2017
GO

DELETE FROM [dbo].[tblServiceCalls] WHERE YEAR([createdOn])<=2020
GO

DELETE FROM [dbo].[tblServiceCalls] WHERE YEAR([createdOn])<=2023
GO



UPDATE STATISTICS [dbo].[tblServiceCalls] WITH FULLSCAN;
GO

ALTER INDEX ALL ON [dbo].[tblServiceCalls] REBUILD;

GO