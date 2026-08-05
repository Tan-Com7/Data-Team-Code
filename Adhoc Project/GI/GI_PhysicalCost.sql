SELECT ivt.costamountphysical
  FROM [D365FO_DATALAKE].[dbo].[inventtrans] ivt
  INNER JOIN [D365FO_DATALAKE].[dbo].[inventdim] ivd 
  ON ivt.inventdimid = ivd.inventdimid
  WHERE 1=1
  AND ivt.referencecategory = 3
  AND ivt.dataareaid = 'gi12'
  AND ivd.inventserialid = 'MRVAALB35T6003502'

