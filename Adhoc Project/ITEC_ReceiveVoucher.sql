SELECT
    CAST(RecVouDateTime AS date) AS RecDate,
    CAST(SalesDateTime AS date) AS SalesDate,
    FORMAT(SUM([จำนวนเงินที่ได้รับ]), 'N0') AS TotalAmount
FROM [PROJECT_1].[dbo].[ITEC_Tender_receive3]
GROUP BY
    CAST(RecVouDateTime AS date),
    CAST(SalesDateTime AS date)
ORDER BY RecVouDateTime ASC, SalesDateTime ASC;