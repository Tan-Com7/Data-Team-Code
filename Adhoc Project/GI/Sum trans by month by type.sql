WITH MonthlySumsTrans AS (
    SELECT 
        FORMAT(ts.DATEPHYSICAL, 'MMM') AS MonthName,
        YEAR(ts.DATEPHYSICAL) AS YearVal,
        MONTH(ts.DATEPHYSICAL) AS MonthVal,
        ts.CompanyCode,
        ts.[FO-ITEMNO],
        ts.transaction_type,
        SUM(ts.QTY) AS TotalQTY
    FROM PROJECT_1.dbo.Transaction_FO ts
    WHERE ts.CompanyCode LIKE 'GI01%'
        AND ts.Transaction_Type IN ('Sales order', 'Purchase order')
        AND ts.DATEPHYSICAL >= '2025-01-01' 
        AND ts.DATEPHYSICAL < '2026-05-01'
        AND ts.[FO-ITEMNO] = 'GI-0700319'
    GROUP BY 
        YEAR(ts.DATEPHYSICAL), 
        MONTH(ts.DATEPHYSICAL),
        FORMAT(ts.DATEPHYSICAL, 'MMM'),
        ts.[FO-ITEMNO],
        ts.transaction_type,
        ts.CompanyCode
)
SELECT 
    MonthName,
    CompanyCode,
    [FO-ITEMNO],
    transaction_type,
    TotalQTY
FROM MonthlySumsTrans
WHERE MonthName IN ('Jan', 'Feb', 'Mar', 'Apr')
ORDER BY YearVal, MonthVal, CompanyCode, [FO-ITEMNO];