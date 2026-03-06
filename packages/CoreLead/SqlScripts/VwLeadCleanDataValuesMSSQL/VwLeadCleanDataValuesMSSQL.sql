IF OBJECT_ID('dbo.VwLeadCleanDataValues', 'V') IS NOT NULL
BEGIN
	DROP VIEW [dbo].[VwLeadCleanDataValues]
END
GO

CREATE VIEW [dbo].[VwLeadCleanDataValues] WITH SCHEMABINDING AS 
SELECT  Lead.Id,
		dbo.fn_NormalizeFullName(Lead.Contact) AS Contact,
		dbo.fn_NormalizeString(Lead.Account, N'0-9a-zа-яא-ת') AS Account, 
		Lead.CountryId,
		Lead.LeadTypeId,
		dbo.fn_NormalizeString(Lead.Email, N'0-9a-zа-яא-ת@_.') AS Email,
		SUBSTRING(REVERSE(dbo.fn_NormalizeString(Lead.BusinesPhone, N'0-9')),0, 10) AS BusinesPhone,
		SUBSTRING(REVERSE(dbo.fn_NormalizeString(Lead.MobilePhone, N'0-9')),0, 10) AS MobilePhone
		FROM dbo.Lead AS Lead
GO

CREATE UNIQUE CLUSTERED INDEX [IVwLeadCleanDataValues_Id] ON [dbo].[VwLeadCleanDataValues]
(
	[Id]
) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_Contact] ON [dbo].[VwLeadCleanDataValues]
(
	[Contact] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_Account] ON [dbo].[VwLeadCleanDataValues]
(
	[Account] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_CountryId] ON [dbo].[VwLeadCleanDataValues]
(
	[CountryId] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_LeadTypeId] ON [dbo].[VwLeadCleanDataValues]
(
	[LeadTypeId] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_Email] ON [dbo].[VwLeadCleanDataValues]
(
	[Email] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_BusinesPhone] ON [dbo].[VwLeadCleanDataValues]
(
	[BusinesPhone] ASC
)
INCLUDE ([Id]) 

CREATE NONCLUSTERED INDEX [IVwLeadCleanDataValues_MobilePhone] ON [dbo].[VwLeadCleanDataValues]
(
	[MobilePhone] ASC
)
INCLUDE ([Id])