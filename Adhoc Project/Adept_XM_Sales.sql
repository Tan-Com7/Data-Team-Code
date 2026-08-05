SELECT sa.SalesId, sa.InvoiceId, sa.WarehouseId, SUM(sa.LineAmount) AS TotalLineAmount, SUM(sa.Quantity) AS TotalQuantity
  FROM [syndpdev001].[dbo].[tb_SalesInvoice] sa
  WHERE sa.SysCompanyId = 'BNN'
  AND sa.InvoiceDate >= '2026-05-01' AND sa.InvoiceDate < '2026-05-31'
  AND sa.WarehouseId LIKE '%XM%'
  GROUP BY sa.SalesId, sa.InvoiceId, sa.WarehouseId
  ORDER by sa.WarehouseId ASC
  
