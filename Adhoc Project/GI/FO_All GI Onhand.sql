SELECT 
	i.dataareaid,
	i.inventlocationid, 
	i.itemid,ti.ItemName, 
	i.inventserialid, 
	i.availphysical, 
	ti.[Material Code], 
	ti.ReferenceId , 
	ti.[Search Name], 
	tfdvs.GroupCategoryName,
	tfdvs.GroupCategoryCode, 
	tfdvs.CategoryName,
	tfdvs.CategoryCode, 
	tfdvs.SubCategoryName,
	tfdvs.SubCategoryCode 
FROM D365FO_DATALAKE.dbo.inventsum as i 
LEFT JOIN syndpdev001.dbo.tm_Item ti 
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet tfdvs 
ON ti.DefaultDimension = tfdvs.FinancialDim 
ON i.itemid = ti.ItemId AND ti.SysCompanyId = 'BNN'
WHERE i.dataareaid LIKE 'BNN'
AND i.availphysical <> 0
AND i.inventlocationid LIKE 'XM%'
ORDER BY i.inventlocationid , i.itemid ASC