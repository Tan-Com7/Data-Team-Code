SELECT 
item.SysCompanyId,
item.ItemId,
item.ItemName,
item.[Tracking Group],
findim.GroupCategoryCode,
findim.GroupCategoryName,
findim.CategoryCode,
findim.CategoryName,
findim.SubCategoryCode,
findim.SubCategoryName
FROM syndpdev001.dbo.tm_Item item
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet findim
ON item.DefaultDimension = findim.FinancialDim
AND item.SysCompanyId = findim.CompanyName
WHERE item.SysCompanyId = 'GI'
AND item.ItemType <> 'Service'
AND item.[Tracking Group] <> 'Specific Identification'
ORDER BY item.SysCompanyId,item.ItemId