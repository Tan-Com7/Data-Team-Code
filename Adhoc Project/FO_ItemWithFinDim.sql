SELECT ti.SysCompanyId , ti.ItemId, ti.ItemName, ti.ItemType, ti.[Search Name] ,ti.ReferenceId, tfdvs.GroupCategoryCode, tfdvs.GroupCategoryName, tfdvs.CategoryCode, tfdvs.CategoryName, tfdvs.SubCategoryCode, tfdvs.SubCategoryName 
FROM syndpdev001.dbo.tm_Item ti 
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet tfdvs 
ON ti.DefaultDimension = tfdvs.FinancialDim 
WHERE ti.SysCompanyId LIKE '%GI%'
AND ti.ItemType = 'Item'
ORDER BY ti.ItemId ASC , ti.SysCompanyId ASC