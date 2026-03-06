IF OBJECT_ID('VwClientAddress', 'V') IS NOT NULL BEGIN 
	DROP VIEW VwClientAddress;
END GO
CREATE VIEW VwClientAddress (
	Id, CreatedOn, CreatedById, ModifiedOn, ModifiedById,
	AddressTypeId, CountryId, RegionId, CityId, [Address], Zip, [Primary],
	ProcessListeners, ClientId, ClientType
	) AS
SELECT ca.Id,
	ca.CreatedOn,
	ca.CreatedById,
	ca.ModifiedOn,
	ca.ModifiedById,
	ca.AddressTypeId,
	ca.CountryId,
	ca.RegionId,
	ca.CityId,
	ca.[Address],
	ca.Zip,
	ca.[Primary],
	0 ProcessListeners,
	ca.ContactId ClientId,
	'Contact' ClientType
FROM ContactAddress ca
UNION ALL 
SELECT aa.Id,
	aa.CreatedOn,
	aa.CreatedById,
	aa.ModifiedOn,
	aa.ModifiedById,
	aa.AddressTypeId,
	aa.CountryId,
	aa.RegionId,
	aa.CityId,
	aa.[Address],
	aa.Zip,
	aa.[Primary],
	0 ProcessListeners,
	aa.AccountId ClientId,
	'Account' ClientType
FROM AccountAddress aa