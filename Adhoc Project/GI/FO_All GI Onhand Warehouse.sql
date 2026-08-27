SELECT
	i.inventlocationid AS WarehouseNo, 
	i.itemid AS ItemNo,
	ti.ItemName AS ItemName, 
	i.dataareaid AS Company,
	i.inventserialid AS SerialOrVIN,
	i.availphysical AS AvailablePhysical,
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
ON i.itemid = ti.ItemId AND ti.SysCompanyId = i.dataareaid
WHERE i.dataareaid LIKE 'GI%'
AND i.availphysical <> 0
ORDER BY i.inventlocationid ,i.itemid ,i.dataareaid ASC