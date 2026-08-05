SELECT  po.SysCompanyId as Company,
		po.SysCreatedDateTime as Date,
		po.PurchId as PONo,
        CASE 
            WHEN po.PurchId LIKE 'PO1%' THEN 'PO Trade'
            WHEN po.PurchId LIKE 'PO2%' THEN 'PO Other'
            ELSE NULL
        END AS POType,
		po.[LineNo] as POLineNo,
		po.ItemId as ItemNo,
		po.ItemName,
		COALESCE(po.Quantity, pl.PurchQty) AS Quantity,
		po.PurchPrice,
		po.VendorAccount,
		po.VendorName,
		item.ItemType,
		findim.GroupCategoryCode, 
		findim.GroupCategoryName,
		findim.CategoryCode,
		findim.CategoryName,
		findim.SubCategoryCode,
		findim.SubCategoryName,
		po.PurchStatus as POStatus
FROM syndpdev001.dbo.tb_PurchOrder po
LEFT JOIN syndpdev001.dbo.tm_Item item
	ON po.ItemId = item.ItemId 
	AND po.SysCompanyId = item.SysCompanyId
LEFT JOIN D365FO_DATALAKE.dbo.purchline pl
	ON po.PurchId = pl.PurchId
	AND po.[LineNo] = pl.LineNumber
	AND po.SysCompanyId = pl.dataareaid
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet findim
	ON item.DefaultDimension = findim.FinancialDim
WHERE po.SysCreatedDateTime >= '2025-01-01'
AND po.PurchId NOT LIKE 'RPO%'
AND po.PurchStatus = 'Invoiced'
ORDER BY po.SysCompanyId,po.SysCreatedDateTime, po.PurchId, po.[LineNo]