SELECT TOP (1000) [FO-ITEMNO]
      ,[ITEC-ITEMNO]
      ,[INVENTSERIALID]
      ,[INVENTBATCHID]
      ,[INVENTLOCATIONID]
      ,[DATEPHYSICAL]
      ,[DATEFINANCIAL]
      ,[REFERENCECATEGORY]
      ,[Transaction_Type]
      ,[Ref.DocNum]
      ,[QTY]
      ,[costamountstd]
      ,[COSTAMOUNTPOSTED]
      ,[COSTAMOUNTADJUSTMENT]
      ,[RealCost]
      ,[InventTrans_RECID]
      ,[TransOrigin_RECID]
      ,[inventdimid]
      ,[Transorigin_Sinkdate]
      ,[CompanyCode]
  FROM [PROJECT_1].[dbo].[Transaction_FO] fot
  WHERE 1=1
    AND fot.INVENTSERIALID IN (
        '863686071000683',
        '863686071000808',
        '863686071000865',
        '863686071000923',
        '863686071001061',
        '863686070205341',
        '863686070221306',
        '863686071000741',
        '863686071001186',
        '863686071001269',
        '864447071015406',
        '863686071000204',
        '864447070057664',
        '864447070067507',
        '864447071015125',
        '864447071015141',
        '864447071015323'
    )