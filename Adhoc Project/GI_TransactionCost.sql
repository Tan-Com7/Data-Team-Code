WITH TransTable AS (
SELECT 
	transfo.CompanyCode as CompanyCode,
	transfo.[FO-ITEMNO] as ItemNo, 
	transfo.DATEFINANCIAL as DateFinancial, 
	transfo.INVENTLOCATIONID as Warehouse,
	transfo.RealCost as Cost
	FROM PROJECT_1.dbo.Transaction_FO transfo
	WHERE transfo.CompanyCode LIKE 'GI%'
	AND transfo.Transaction_Type = 'Purchase order'
	AND transfo.DATEFINANCIAL = ''
	GROUP BY transfo.CompanyCode,transfo.[FO-ITEMNO],transfo.DATEFINANCIAL,transfo.INVENTLOCATIONID,transfo.RealCost
)
SELECT
trans.CompanyCode,
trans.ItemNo,
trans.DateFinancial,
trans.Warehouse,
trans.Cost,
item.ItemName,
findim.GroupCategoryCode,
findim.GroupCategoryName,
findim.CategoryCode,
findim.CategoryName,
findim.SubCategoryCode,
findim.SubCategoryName
FROM transTable trans
LEFT JOIN syndpdev001.dbo.tm_Item item
ON trans.ItemNo = item.ItemId
AND trans.CompanyCode = item.SysCompanyId
LEFT JOIN syndpdev001.dbo.tm_FinDimValueSet findim
ON item.DefaultDimension = findim.FinancialDim
AND item.SysCompanyId = findim.CompanyName
ORDER BY trans.CompanyCode,trans.ItemNo

