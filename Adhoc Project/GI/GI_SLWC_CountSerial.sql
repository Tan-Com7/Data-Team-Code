SELECT *
  FROM [syndpdev001].[dbo].[vtb_SalesLineWithCost]
  where SysCompanyId like 'gi%'
and SerialId is not null
and GroupCategoryCode in ('502','503', '504' ,'505', '512'  ,'514' ,'515' ,'517' ,'518','521' ) 
and (lower(ItemName) not like '%apple%' and lower(ItemName) not like '%xiaomi%' )