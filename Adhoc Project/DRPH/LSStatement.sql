SELECT TOP 1000 
gj.ledgeraccount
,*
  FROM [D365FO_DATALAKE].[dbo].[subledgervouchergeneraljournalentry] slj
  LEFT JOIN [D365FO_DATALAKE].[dbo].[generaljournalaccountentry] gj
  ON slj.generaljournalentry = gj.generaljournalentry
  WHERE 1=1
  AND slj.voucher LIKE 'LS%'
  AND slj.voucherdataareaid = 'DRPH'
  --AND (slj.accountingdate > '' AND slj.accountingdate < '')
  --AND gj.ledgeraccount LIKE '90000%'
  --AND gj.text = 'Ls Retail post statement ,' 
  AND slj.voucher = 'LS230002377'
  ORDER BY slj.accountingdate ASC
  --LS post statement , New
  --Ls Retail post statement , Old