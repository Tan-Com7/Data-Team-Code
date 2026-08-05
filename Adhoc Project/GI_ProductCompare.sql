-- GIHQ
WITH ProductCTE AS (
    SELECT 
        pd.PRODUCTNUMBER as ItemId,
        pd.PRODUCTNAME as ItemName,
        it.SysCompanyId as Company,
        it.ItemId as rp_ItemId,
        it.ItemName as rp_ItemName,
        COUNT(*) OVER (PARTITION BY pd.PRODUCTNUMBER) AS DuplicateCount,
        ROW_NUMBER() OVER (PARTITION BY pd.PRODUCTNUMBER ORDER BY it.SysCompanyId) AS RowNumber
    FROM TAN_MIS.dbo.Products_GI pd
    LEFT JOIN syndpdev001.dbo.tm_Item it
    ON pd.PRODUCTNUMBER COLLATE Thai_100_CI_AS_SC_UTF8 = it.ItemId COLLATE Thai_100_CI_AS_SC_UTF8
)
SELECT * FROM ProductCTE
WHERE DuplicateCount < 13
ORDER BY ItemId, Company
