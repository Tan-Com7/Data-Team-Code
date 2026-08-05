SELECT 
    YEAR(poin.InvoiceDate) AS InvoiceYear,
    poin.VendAccount,
    poin.VendName,
    SUM(poin.LineAmount) AS SumPurch
FROM [syndpdev001].[dbo].[tb_PurchInvoice] poin
WHERE poin.SysCompanyId = 'DRPH'
GROUP BY YEAR(poin.InvoiceDate),
    poin.VendAccount,
    poin.VendName
ORDER BY InvoiceYear, poin.VendAccount;
