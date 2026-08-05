SELECT *
FROM syndpdev001.dbo.tm_Item ti 
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet tfdvs 
ON ti.DefaultDimension = tfdvs.FinancialDim 
WHERE ti.SysCompanyId LIKE '%GI%'
AND tfdvs.GroupCategoryCode IN ('501','502','504','505','512','514','515')

--Comment Test
--test by june