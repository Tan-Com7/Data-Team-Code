SELECT *,
((slwc.LineAmountBV - slwc.COGS) / NULLIF(slwc.LineAmountBV, 0)*100) AS GPPercent
  FROM [syndpdev001].[dbo].[vtb_SalesLineWithCost] slwc
  WHERE 1=1
  AND slwc.SysCompanyId = 'GI03'
  AND slwc.SerialId != ''
  AND slwc.COGS = 0
  AND SalesId LIKE '%SO%'

