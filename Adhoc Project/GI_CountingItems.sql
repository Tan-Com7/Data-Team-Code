SELECT 
    item.SysCompanyId,
    COUNT(item.ItemId) AS UniqueItemCount
FROM syndpdev001.dbo.tm_Item item
WHERE item.SysCompanyId LIKE 'GI%'
GROUP BY item.SysCompanyId
ORDER BY item.SysCompanyId;