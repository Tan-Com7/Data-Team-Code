WITH MonthlySums AS (
    SELECT 
        FORMAT(ts.DATEPHYSICAL, 'MMM') AS MonthName,
        DATEFROMPARTS(YEAR(ts.DATEPHYSICAL), MONTH(ts.DATEPHYSICAL), 1) AS MonthStart,
        EOMONTH(ts.DATEPHYSICAL) AS MonthEnd,
        ts.CompanyCode,
        ts.[FO-ITEMNO],
        SUM(ts.QTY) AS MonthlyQTY
    FROM PROJECT_1.dbo.Transaction_FO ts
    WHERE ts.CompanyCode LIKE 'GI01%'
        AND ts.DATEPHYSICAL >= '2025-01-01' 
        AND ts.DATEPHYSICAL < '2026-05-01'
        AND ts.[FO-ITEMNO] LIKE 'GI-0700319'
    GROUP BY 
        YEAR(ts.DATEPHYSICAL), 
        MONTH(ts.DATEPHYSICAL),
        FORMAT(ts.DATEPHYSICAL, 'MMM'),
        DATEFROMPARTS(YEAR(ts.DATEPHYSICAL), MONTH(ts.DATEPHYSICAL), 1),
        EOMONTH(ts.DATEPHYSICAL),
        ts.CompanyCode,
        ts.[FO-ITEMNO]
)
SELECT 
    MonthName,
    'Begin From - To ' + CONVERT(VARCHAR(10), MonthEnd, 103) AS DateRange,
    CompanyCode,
    [FO-ITEMNO],
    SUM(MonthlyQTY) OVER (PARTITION BY CompanyCode, [FO-ITEMNO] ORDER BY MonthStart) AS CumulativeQTY
FROM MonthlySums
WHERE MonthName IN ('Jan', 'Feb', 'Mar', 'Apr')
ORDER BY MonthStart, CompanyCode, [FO-ITEMNO];