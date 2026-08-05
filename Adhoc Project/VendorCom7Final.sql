SELECT vendof.VendorID,
       vendof.D365_SupCode,
       vendof.ITEC_SubCode,
       vendof.VendorName,
       vendof.TaxID,
       vendof.Address,
       vendbank.AccountID,
       vendbank.AccountNum,
       vendlake.createddatetime as CreatedDate,
       vendlake.modifieddatetime as ModifiedDate
FROM TAN_MIS.dbo.VendorMappingSubCodeLatest vendof
LEFT JOIN TAN_MIS.dbo.Vendor_bank_accounts vendbank
  ON vendof.VendorID = vendbank.VendAccount
LEFT JOIN D365FO_DATALAKE.dbo.vendtable vendlake
  ON vendof.VendorID COLLATE Thai_100_CI_AS_SC_UTF8 = vendlake.AccountNum COLLATE Thai_100_CI_AS_SC_UTF8
  AND vendlake.dataareaid = 'Com7'
ORDER BY vendof.VendorID ASC