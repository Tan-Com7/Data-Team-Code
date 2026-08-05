-- Simplified template structure
WITH MonthlySums AS (
    -- Your current Sum Cumulative by month.sql
    SELECT 
        FORMAT(ts.DATEPHYSICAL, 'MMM') AS MonthName,
        DATEFROMPARTS(YEAR(ts.DATEPHYSICAL), MONTH(ts.DATEPHYSICAL), 1) AS MonthStart,
        EOMONTH(ts.DATEPHYSICAL) AS MonthEnd,
        ts.CompanyCode,
        ts.[FO-ITEMNO],
        SUM(ts.QTY) AS MonthlyQTY
    FROM PROJECT_1.dbo.Transaction_FO ts
    WHERE ts.CompanyCode LIKE 'GI%'
        AND ts.DATEPHYSICAL >= '2025-01-01' 
        AND ts.DATEPHYSICAL < '2026-05-01'
        AND ts.[FO-ITEMNO] LIKE 'GI-07%'
    GROUP BY 
        YEAR(ts.DATEPHYSICAL), 
        MONTH(ts.DATEPHYSICAL),
        FORMAT(ts.DATEPHYSICAL, 'MMM'),
        DATEFROMPARTS(YEAR(ts.DATEPHYSICAL), MONTH(ts.DATEPHYSICAL), 1),
        EOMONTH(ts.DATEPHYSICAL),
        ts.CompanyCode,
        ts.[FO-ITEMNO]
),
Query1_Results AS (
    SELECT 
        MonthName,
        'Begin From - To ' + CONVERT(VARCHAR(10), MonthEnd, 103) AS DateRange,
        CompanyCode,
        [FO-ITEMNO],
        MonthStart,
        SUM(MonthlyQTY) OVER (PARTITION BY CompanyCode, [FO-ITEMNO] ORDER BY MonthStart) AS CumulativeQTY
    FROM MonthlySums
    WHERE MonthName IN ('Jan', 'Feb', 'Mar', 'Apr')
),
Query2_Results AS (
    -- Sum trans by month by type.sql (pivoted by transaction type)
    SELECT 
        FORMAT(ts.DATEPHYSICAL, 'MMM') AS MonthName,
        ts.CompanyCode,
        ts.[FO-ITEMNO],
        SUM(CASE WHEN ts.transaction_type = 'Purchase order' THEN ts.QTY ELSE 0 END) AS InboundQTY,
        SUM(CASE WHEN ts.transaction_type = 'Sales order' THEN ts.QTY ELSE 0 END) AS OutboundQTY
    FROM PROJECT_1.dbo.Transaction_FO ts
    WHERE ts.CompanyCode LIKE 'GI%'
        AND ts.Transaction_Type IN ('Sales order', 'Purchase order')
        AND ts.DATEPHYSICAL >= '2025-01-01' 
        AND ts.DATEPHYSICAL < '2026-05-01'
    GROUP BY 
        YEAR(ts.DATEPHYSICAL), 
        MONTH(ts.DATEPHYSICAL),
        FORMAT(ts.DATEPHYSICAL, 'MMM'),
        ts.[FO-ITEMNO],
        ts.CompanyCode
)
SELECT 
    q1.MonthName,
    q1.DateRange,
    q1.CompanyCode,
    q1.[FO-ITEMNO],
    it.ItemName,
    COALESCE(q2.InboundQTY, 0) AS InboundQTY,
    COALESCE(q2.OutboundQTY, 0) AS OutboundQTY,
    q1.CumulativeQTY as StockMonthEndQTY
FROM Query1_Results q1
LEFT JOIN Query2_Results q2 
    ON q1.MonthName = q2.MonthName 
    AND q1.CompanyCode = q2.CompanyCode 
    AND q1.[FO-ITEMNO] = q2.[FO-ITEMNO]
LEFT JOIN syndpdev001.dbo.tm_Item it 
    ON q1.[FO-ITEMNO] = it.ItemId
    AND q1.CompanyCode = it.SysCompanyId
WHERE q1.MonthName IN ('Jan', 'Feb', 'Mar', 'Apr')
ORDER BY q1.MonthStart, q1.CompanyCode, q1.[FO-ITEMNO];