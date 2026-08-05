SELECT  polake.dataareaid as Company,
		polake.createddatetime as Date,
		polake.PurchId as PONo,
        CASE 
            WHEN polake.PurchId LIKE 'PO1%' THEN 'PO Trade'
            WHEN polake.PurchId LIKE 'PO2%' THEN 'PO Other'
            ELSE 'PO Com7'
        END AS POType,
		polake.linenumber as POLineNo,
		polake.itemid as ItemNo,
		item.ItemName,
		polake.purchqty as Quantity,
		polake.PurchPrice,
		polake.vendaccount,
		vend.VendorName,
		item.ItemType,
		findim.GroupCategoryCode, 
		findim.GroupCategoryName,
		findim.CategoryCode,
		findim.CategoryName,
		findim.SubCategoryCode,
		findim.SubCategoryName
FROM D365FO_DATALAKE.dbo.purchline polake
LEFT JOIN syndpdev001.dbo.tm_Item item
	ON polake.itemid = item.ItemId 
	AND polake.dataareaid = item.SysCompanyId
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet findim
	ON item.DefaultDimension = findim.FinancialDim
LEFT JOIN syndpdev001.dbo.tm_Vendor vend
	ON polake.vendaccount = vend.VendorAccount
	AND polake.dataareaid = vend.SysCompanyId
WHERE polake.createddatetime >= '2025-01-01'
AND polake.purchid NOT LIKE 'RPO%'
AND polake.purchid LIKE 'po%'
AND polake.dataareaid = 'com7'
ORDER BY polake.dataareaid, polake.createddatetime, polake.PurchId, polake.linenumber