CREATE OR REPLACE VIEW "public"."VwClientAddress"
(
    "Id",
    "CreatedOn",
    "CreatedById",
    "ModifiedOn",
    "ModifiedById",
    "AddressTypeId",
    "CountryId",
    "RegionId",
    "CityId",
    "Address",
    "Zip",
    "Primary",
    "ProcessListeners",
    "ClientId",
    "ClientType"
)
AS
SELECT "ContactAddress"."Id" AS "Id",
    "ContactAddress"."CreatedOn",
    "ContactAddress"."CreatedById",
    "ContactAddress"."ModifiedOn",
    "ContactAddress"."ModifiedById",
    "ContactAddress"."AddressTypeId",
    "ContactAddress"."CountryId",
    "ContactAddress"."RegionId",
    "ContactAddress"."CityId",
    "ContactAddress"."Address",
    "ContactAddress"."Zip",
    "ContactAddress"."Primary",
    0 AS "ProcessListeners",
    "ContactAddress"."ContactId" AS "ClientId",
    'Contact' AS "ClientType"
FROM "public"."ContactAddress"
UNION ALL
SELECT "AccountAddress"."Id" AS "Id",
    "AccountAddress"."CreatedOn",
    "AccountAddress"."CreatedById",
    "AccountAddress"."ModifiedOn",
    "AccountAddress"."ModifiedById",
    "AccountAddress"."AddressTypeId",
    "AccountAddress"."CountryId",
    "AccountAddress"."RegionId",
    "AccountAddress"."CityId",
    "AccountAddress"."Address",
    "AccountAddress"."Zip",
    "AccountAddress"."Primary",
    0 AS "ProcessListeners",
    "AccountAddress"."AccountId" AS "ClientId",
    'Account' AS "ClientType"
FROM "public"."AccountAddress"