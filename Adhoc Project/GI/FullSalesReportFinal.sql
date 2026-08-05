-- Created by GitHub Copilot in SSMS - review carefully before executing
WITH sale_line AS (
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
        MAX(sl.transdate) AS transdate
    FROM [syndpdev001].[dbo].[vtb_SalesLineWithCost] sl
    WHERE sl.SysCompanyId LIKE 'gi%'
      AND sl.SerialId IS NOT NULL
      AND sl.GroupCategoryCode IN ('502','503','504','505','512','514','515','517','518','521')
      AND LOWER(sl.ItemName) NOT LIKE '%apple%'
      AND LOWER(sl.ItemName) NOT LIKE '%xiaomi%'
    GROUP BY
        sl.SysCompanyId,
        sl.SysCompanyName,
        sl.itemid,
        sl.ItemName,
        sl.SerialId
    HAVING SUM(sl.Quantity) > 0
),
received_txn AS (
    SELECT DISTINCT
        t.CompanyCode,
        t.DATEPHYSICAL,
        t.[Ref.DocNum],
        t.INVENTSERIALID
    FROM PROJECT_1.dbo.Transaction_FO t
    WHERE t.CompanyCode LIKE 'gi%'
      AND t.REFERENCECATEGORY = 3
),
summary AS (
    SELECT
        sl.*,
        r.DATEPHYSICAL AS ReceivedDate,
        r.[Ref.DocNum] AS RefDocNo,
        -- Price calculations
        (sl.lineamountbv + sl.DiscountAmount) * 1.07 AS FullPrice,
        ((sl.lineamountbv + sl.DiscountAmount) * 1.07) - (((sl.lineamountbv + sl.DiscountAmount) * 1.07)/1.07) AS VAT,
        (sl.lineamountbv + sl.DiscountAmount) AS PriceExVAT,
        sl.DiscountAmount AS Discount,
        ((sl.lineamountbv) * 1.07) - ((sl.lineamountbv * 1.07) - sl.lineamountbv) AS PriceExVATAfDisc,
        ((sl.lineamountbv) * 1.07) - ((sl.lineamountbv * 1.07) - sl.lineamountbv) - sl.COGS AS GPAm,
        CASE
            WHEN NULLIF(((sl.lineamountbv) * 1.07) - ((sl.lineamountbv * 1.07) - sl.lineamountbv), 0) IS NULL
                THEN NULL
            ELSE ((((sl.lineamountbv) * 1.07) - ((sl.lineamountbv * 1.07) - sl.lineamountbv) - sl.COGS)
                  / NULLIF(((sl.lineamountbv) * 1.07) - ((sl.lineamountbv * 1.07) - sl.lineamountbv), 0)) * 100
        END AS GPPer,
        ivt.referencecategory AS refcat,
        ivt.costamountphysical AS CostPhysical,
        COUNT(*) OVER (PARTITION BY sl.SerialId) AS SerialIDDuplicateCount,
        ROW_NUMBER() OVER (PARTITION BY sl.SerialId ORDER BY r.DATEPHYSICAL DESC) AS DuplicateRowNum
    FROM sale_line sl
    LEFT JOIN received_txn r
        ON sl.SysCompanyId = r.CompanyCode
       AND sl.SerialId = r.INVENTSERIALID
    LEFT JOIN D365FO_DATALAKE.dbo.inventdim ivd
        ON sl.SerialId = ivd.inventserialid
       AND sl.SysCompanyId = ivd.dataareaid
    INNER JOIN D365FO_DATALAKE.dbo.inventtrans ivt
        ON ivd.inventdimid = ivt.inventdimid
    WHERE ivt.costamountphysical > 0
      AND ivt.referencecategory IN (3, 4)
),
finaltb AS (
SELECT
    sumtb.SysCompanyId,
    sumtb.SysCompanyName,
    sumtb.itemid,
    sumtb.ItemName,
    sumtb.SerialId,
    sumtb.COGS,
    sumtb.lineamount,
    sumtb.LineAmountTax,
    sumtb.lineamountbv,
    sumtb.DiscountAmount,
    sumtb.GP,
    sumtb.GPPercent,
    sumtb.transdate,
    sumtb.ReceivedDate,
    sumtb.RefDocNo,
    sumtb.FullPrice,
    sumtb.VAT,
    sumtb.PriceExVAT,
    sumtb.Discount,
    sumtb.PriceExVATAfDisc,
    sumtb.GPAm,
    sumtb.GPPer,
    sumtb.refcat,
    sumtb.CostPhysical,
    sumtb.SerialIDDuplicateCount,
    sumtb.DuplicateRowNum,
    CASE WHEN sumtb.COGS = 0.00 OR sumtb.COGS IS NULL THEN sumtb.CostPhysical ELSE sumtb.COGS END AS COGS_Final,
    slwc.CustomerAccount,
    slwc.SalesId,
    slwc.TransDate as TransactionDate
    ,
    COUNT(*) OVER (PARTITION BY sumtb.SerialId) AS SNDup,
    ROW_NUMBER() OVER (PARTITION BY sumtb.SerialId ORDER BY slwc.TransDate DESC) AS DupNumrow
FROM summary AS sumtb
LEFT JOIN syndpdev001.dbo.vtb_SalesLineWithCost slwc
ON sumtb.SerialId = slwc.SerialId
AND sumtb.SysCompanyId = slwc.SysCompanyId
WHERE sumtb.DuplicateRowNum = 1
)
SELECT 
final.SysCompanyId as Company,
final.SysCompanyName as CompanyName,
final.itemid,
final.itemName,
final.SerialId as VINNumber,
final.COGS_Final as Cost,
final.FullPrice,
final.VAT,
final.PriceExVAT,
final.Discount,
final.PriceExVATAfDisc,
final.PriceExVATAfDisc - final.COGS_Final as FinaGPAmount,
((final.PriceExVATAfDisc - final.COGS_Final)/final.PriceExVATAfDisc)*100 as FinalGPPercent,
final.RefDocNo as PONumber,
final.ReceivedDate as POReceivedDate,
final.CustomerAccount as CustomerNo,
final.SalesId as SalesOrder,
final.TransactionDate as InvoiceDate,

custjn.bpc_remark,
custjn.bpc_custname
FROM finaltb as final
LEFT JOIN [D365FO_DATALAKE].[dbo].CustInvoiceJour custjn
ON final.SalesId = custjn.salesid
AND final.SysCompanyId = custjn.dataareaid
WHERE final.DupNumrow = 1
ORDER BY final.SerialId