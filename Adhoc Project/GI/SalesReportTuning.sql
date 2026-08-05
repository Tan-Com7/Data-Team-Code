WITH sale_line_grouped AS (
    -- STEP 1: Fast Hash Aggregation. We group the massive table first to shrink the row count.
    SELECT
        sl.SysCompanyId,
        sl.SysCompanyName,
        sl.itemid,
        sl.ItemName,
        sl.SerialId,
        SUM(sl.COGS) AS COGS,
        SUM(sl.lineamount) AS lineamount,
        SUM(sl.LineAmountTax) AS LineAmountTax,
        SUM(sl.lineamountbv) AS lineamountbv,
        SUM(sl.DiscountAmount) AS DiscountAmount,
        SUM(sl.GP) AS GP,
        SUM(sl.GPpercent) AS GPPercent,
        MAX(sl.transdate) AS transdate_max
    FROM [syndpdev001].[dbo].[vtb_SalesLineWithCost] sl
    WHERE sl.SysCompanyId LIKE 'gi%'
      AND sl.SerialId IS NOT NULL
      AND sl.GroupCategoryCode IN ('502','503','504','505','512','514','515','517','518','521')
      AND sl.ItemName NOT LIKE '%apple%' 
      AND sl.ItemName NOT LIKE '%xiaomi%'
    GROUP BY
        sl.SysCompanyId,
        sl.SysCompanyName,
        sl.itemid,
        sl.ItemName,
        sl.SerialId
    HAVING SUM(sl.Quantity) > 0
),
sale_line_latest_info AS (
    -- STEP 2: Fetch the latest SalesId/Customer for each Serial safely without grouping
    SELECT 
        SysCompanyId, 
        SerialId, 
        CustomerAccount, 
        SalesId, 
        TransDate AS TransactionDate,
        ROW_NUMBER() OVER (PARTITION BY SysCompanyId, SerialId ORDER BY TransDate DESC) AS rn
    FROM [syndpdev001].[dbo].[vtb_SalesLineWithCost]
    WHERE SysCompanyId LIKE 'gi%' 
      AND SerialId IS NOT NULL
),
received_txn_dedup AS (
    -- STEP 3: Deduplicate transaction records BEFORE joining
    SELECT 
        CompanyCode,
        INVENTSERIALID,
        DATEPHYSICAL AS ReceivedDate,
        [Ref.DocNum] AS RefDocNo,
        ROW_NUMBER() OVER(PARTITION BY CompanyCode, INVENTSERIALID ORDER BY DATEPHYSICAL DESC) as rn
    FROM PROJECT_1.dbo.Transaction_FO
    WHERE CompanyCode LIKE 'gi%'
      AND REFERENCECATEGORY = 3
),
cost_data_dedup AS (
    -- STEP 4: Deduplicate cost records BEFORE joining to avoid Cartesian explosion
    SELECT 
        ivd.dataareaid,
        ivd.inventserialid,
        ivt.referencecategory AS refcat,
        ivt.costamountphysical AS CostPhysical,
        ROW_NUMBER() OVER(PARTITION BY ivd.dataareaid, ivd.inventserialid ORDER BY ivt.costamountphysical DESC) as rn
    FROM D365FO_DATALAKE.dbo.inventdim ivd
    INNER JOIN D365FO_DATALAKE.dbo.inventtrans ivt 
        ON ivd.inventdimid = ivt.inventdimid
    WHERE ivt.costamountphysical > 0
      AND ivt.referencecategory IN (3, 4)
)

-- FINAL SELECT: Everything is now a clean 1-to-1 LEFT JOIN. 
-- SQL Server will use highly efficient Hash Matches.
SELECT
    sl.SysCompanyId,
    sl.SysCompanyName,
    sl.itemid,
    sl.ItemName,
    sl.SerialId,
    sl.COGS,
    sl.lineamount,
    sl.LineAmountTax,
    sl.lineamountbv,
    sl.DiscountAmount,
    sl.GP,
    sl.GPPercent,
    sl.transdate_max AS transdate,
    
    r.ReceivedDate,
    r.RefDocNo,
    
    -- Keeping the mathematically simplified formulas (saves CPU cycles)
    (sl.lineamountbv + sl.DiscountAmount) * 1.07 AS FullPrice,
    (sl.lineamountbv * 0.07) AS VAT,
    ((sl.lineamountbv + sl.DiscountAmount) * 1.07) - (sl.lineamountbv * 0.07) AS PriceExVAT,
    sl.DiscountAmount AS Discount,
    sl.lineamountbv AS PriceExVATAfDisc, 
    sl.lineamountbv - sl.COGS AS GPAm,
    CASE 
        WHEN sl.lineamountbv = 0 THEN NULL
        ELSE ((sl.lineamountbv - sl.COGS) / sl.lineamountbv) * 100
    END AS Percents,
    
    c.refcat,
    c.CostPhysical,
    
    1 AS SerialIDDuplicateCount,
    1 AS DuplicateRowNum,
    
    CASE 
        WHEN sl.COGS = 0 OR sl.COGS IS NULL THEN c.CostPhysical 
        ELSE sl.COGS 
    END AS COGS_Final,
    
    info.CustomerAccount,
    info.SalesId,
    info.TransactionDate,
    
    1 AS SNDup,
    1 AS DupNumrow,
    
    custjn.bpc_remark,
    custjn.bpc_custname

FROM sale_line_grouped sl

-- Only join the exact single record (WHERE rn = 1) from our CTEs
LEFT JOIN sale_line_latest_info info
    ON sl.SysCompanyId = info.SysCompanyId 
   AND sl.SerialId = info.SerialId 
   AND info.rn = 1
   
LEFT JOIN received_txn_dedup r
    ON sl.SysCompanyId = r.CompanyCode 
   AND sl.SerialId = r.INVENTSERIALID 
   AND r.rn = 1
   
LEFT JOIN cost_data_dedup c
    ON sl.SysCompanyId = c.dataareaid 
   AND sl.SerialId = c.inventserialid 
   AND c.rn = 1
   
LEFT JOIN [D365FO_DATALAKE].[dbo].CustInvoiceJour custjn
    ON info.SalesId = custjn.salesid
   AND sl.SysCompanyId = custjn.dataareaid

ORDER BY sl.SerialId;